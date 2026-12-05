import '../../features/advisor/domain/advisor_engine.dart';
import '../../features/stocking/domain/stocking_engine.dart';
import '../../features/water_parameters/domain/threshold_calculator.dart';
import '../../features/water_parameters/domain/water_safety_analyzer.dart';
import '../database/app_database.dart';
import '../domain/entities.dart';
import '../domain/enums.dart';
import '../localization/glossary_pl.dart';
import 'alert_service.dart';

/// Everything known about one tank at a point in time, loaded from SQLite.
class TankContext {
  const TankContext({
    required this.aquarium,
    required this.inhabitants,
    required this.stock,
    required this.latest,
    required this.thresholds,
    required this.behavior,
    required this.recentEvents,
    required this.recentContext,
    required this.sensors,
  });

  final Aquarium aquarium;
  final List<TankInhabitant> inhabitants;
  final List<StockEntry> stock;
  final WaterReading? latest;
  final ThresholdSet thresholds;
  final BehaviorSnapshot? behavior;
  final List<VideoEventLog> recentEvents;
  final List<UserContextLog> recentContext;
  final List<SensorDevice> sensors;

  static Future<TankContext?> load(AppDatabase db, String aquariumId, DateTime now) async {
    final aquarium = await db.aquariumDao.getById(aquariumId);
    if (aquarium == null) return null;
    final species = {for (final s in await db.speciesDao.getAll()) s.id: s};
    final inhabitants = await db.inhabitantDao.getFor(aquariumId);
    final stock = [
      for (final i in inhabitants)
        if (species[i.speciesId] != null) StockEntry(species[i.speciesId]!, i.quantity),
    ];
    return TankContext(
      aquarium: aquarium,
      inhabitants: inhabitants,
      stock: stock,
      latest: await db.waterDao.getLatest(aquariumId),
      thresholds: ThresholdCalculator.compute(
        tankType: aquarium.tankType,
        co2Enabled: aquarium.co2Enabled,
        species: stock.map((e) => e.species).toList(),
      ),
      behavior: await db.behaviorDao.getLatest(aquariumId),
      recentEvents: await db.videoEventDao.getSince(aquariumId, now.subtract(const Duration(days: 7))),
      recentContext: await db.contextDao.getSince(aquariumId, now.subtract(const Duration(days: 14))),
      sensors: await db.sensorDao.getFor(aquariumId),
    );
  }

  AdvisorInput toAdvisorInput(DateTime now) => AdvisorInput(
        aquarium: aquarium,
        stock: stock,
        inhabitants: inhabitants,
        latest: latest,
        thresholds: thresholds,
        behavior: behavior,
        recentEvents: recentEvents,
        recentContext: recentContext,
        sensors: sensors,
        now: now,
      );
}

/// Persists advisor output: creates new plans and refreshes open ones while
/// keeping the user's checklist progress.
class AdvisorService {
  AdvisorService({required this.db, required this.now, required this.newId});
  final AppDatabase db;
  final DateTime Function() now;
  final String Function() newId;

  /// Re-evaluates the advisor. Returns all currently open plans (new or updated).
  Future<List<AdvisorRecommendation>> refresh(String aquariumId) async {
    final t = now();
    final ctx = await TankContext.load(db, aquariumId, t);
    if (ctx == null) return const [];
    final drafts = AdvisorEngine.evaluate(ctx.toAdvisorInput(t));
    final existing = await db.advisorDao.getFor(aquariumId);
    final out = <AdvisorRecommendation>[];
    for (final d in drafts) {
      final open = existing.where((e) => e.ruleKey == d.ruleKey && e.status != RecommendationStatus.resolved).firstOrNull;
      if (open != null) {
        final merged = AdvisorEngine.mergeInto(open, d);
        await db.advisorDao.upsert(merged);
        out.add(merged);
        continue;
      }
      final recentlyResolved = existing.any((e) =>
          e.ruleKey == d.ruleKey && e.status == RecommendationStatus.resolved && e.createdAt.isAfter(t.subtract(const Duration(hours: 2))));
      if (recentlyResolved) continue;
      final created = d.copyWith(id: newId(), createdAt: t);
      await db.advisorDao.upsert(created);
      out.add(created);
    }
    return out;
  }

  Future<void> toggleStep(AdvisorRecommendation rec, String stepId, bool done) async {
    final steps = [for (final s in rec.steps) s.id == stepId ? s.copyWith(isDone: done) : s];
    final allDone = steps.every((s) => s.isDone);
    final status = allDone
        ? RecommendationStatus.resolved
        : (steps.any((s) => s.isDone) ? RecommendationStatus.inProgress : RecommendationStatus.open);
    await db.advisorDao.upsert(rec.copyWith(steps: steps, status: status));
  }

  Future<void> setStatus(AdvisorRecommendation rec, RecommendationStatus status) =>
      db.advisorDao.upsert(rec.copyWith(status: status));
}

/// Orchestrates water/sensor evaluation → alerts → advisor refresh.
class AnalysisService {
  AnalysisService({required this.db, required this.alerts, required this.advisor, required this.now});
  final AppDatabase db;
  final AlertService alerts;
  final AdvisorService advisor;
  final DateTime Function() now;

  static String ruleForParam(WaterParam p) => switch (p) {
        WaterParam.nh3 || WaterParam.no2 => 'nitrogen_cycle',
        WaterParam.no3 => 'high_nitrate',
        WaterParam.temp => 'temperature',
        WaterParam.o2 => 'hypoxia',
        _ => '',
      };

  /// Full evaluation of one tank. Safe to call often (alerts are de-duplicated).
  Future<List<AdvisorRecommendation>> evaluate(String aquariumId, {bool push = true}) async {
    final recs = await advisor.refresh(aquariumId);
    final t = now();
    final ctx = await TankContext.load(db, aquariumId, t);
    if (ctx == null) return recs;
    String routeFor(String ruleKey, String fallback) {
      final rec = recs.where((r) => r.ruleKey == ruleKey).firstOrNull;
      return rec == null ? fallback : '/obsada/doradca/${rec.id}';
    }

    // Water parameters.
    final latest = ctx.latest;
    if (latest != null) {
      for (final p in ThresholdCalculator.visibleParams(ctx.aquarium)) {
        final v = latest.valueOf(p);
        final range = ctx.thresholds[p];
        final st = WaterSafetyAnalyzer.evaluate(p, v, range, marine: ctx.aquarium.isMarine);
        if (st != ParamStatus.warning && st != ParamStatus.critical) continue;
        final tier = st == ParamStatus.critical ? Severity.critical : Severity.warning;
        final low = v! < range.min;
        await alerts.raise(
          aquariumId: aquariumId,
          tier: tier,
          source: AlertSource.water,
          titlePl: '${p.pl}: ${p.formatWithUnit(v)}${tier == Severity.critical ? ' – alarm!' : ''}',
          messagePl: '${low ? 'Poniżej' : 'Powyżej'} bezpiecznego zakresu dla obsady '
              '(${p.format(range.min)}–${p.format(range.max)}${p.unit.isEmpty ? '' : ' ${p.unit}'}). '
              '${tier == Severity.critical ? 'Natychmiast zobacz plan działania.' : 'Sprawdź zalecenia doradcy.'}',
          route: routeFor(ruleForParam(p), '/woda'),
          dedupKey: 'water:$aquariumId:${p.name}:${tier.name}',
          push: push,
        );
      }
    }

    // Sensors.
    for (final s in ctx.sensors) {
      final stale = t.difference(s.lastUpdatedAt) > const Duration(minutes: 15);
      if (s.status == SensorStatus.offline || (stale && s.connectionMode != ConnectionMode.simulated)) {
        await alerts.raise(
          aquariumId: aquariumId,
          tier: Severity.warning,
          source: AlertSource.sensor,
          titlePl: 'Sensor offline: ${s.namePl}',
          messagePl: 'Brak danych od ${t.difference(s.lastUpdatedAt).inMinutes} min. Sprawdź zasilanie i połączenie.',
          route: routeFor('sensor_offline', '/woda?seg=1'),
          dedupKey: 'sensor_offline:${s.id}',
          push: push,
        );
      }
      final due = s.nextCalibrationDue;
      if (s.status == SensorStatus.needsCalibration || (due != null && due.isBefore(t))) {
        await alerts.raise(
          aquariumId: aquariumId,
          tier: Severity.warning,
          source: AlertSource.sensor,
          titlePl: 'Zaległa kalibracja: ${s.namePl}',
          messagePl: 'Odczyty mogą być niedokładne. Skalibruj sensor (Woda i Sensory → Sensory → Kalibruj teraz).',
          route: '/woda?seg=1',
          dedupKey: 'sensor_cal:${s.id}',
          dedupWindow: const Duration(hours: 24),
          push: push,
        );
      }
      if (s.status == SensorStatus.lowBattery) {
        await alerts.raise(
          aquariumId: aquariumId,
          tier: Severity.info,
          source: AlertSource.sensor,
          titlePl: 'Słaba bateria: ${s.namePl}',
          messagePl: 'Poziom baterii ${s.batteryPct ?? 0}%. Wymień baterię w najbliższym czasie.',
          route: '/woda?seg=1',
          dedupKey: 'sensor_battery:${s.id}',
          dedupWindow: const Duration(hours: 24),
          push: push,
        );
      }
    }
    return recs;
  }
}
