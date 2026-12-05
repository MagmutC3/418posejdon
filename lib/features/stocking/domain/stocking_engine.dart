import 'dart:math' as math;

import '../../../core/domain/entities.dart';
import '../../../core/domain/enums.dart';
import '../../../core/localization/glossary_pl.dart';
import '../../water_parameters/domain/threshold_calculator.dart';

class StockEntry {
  const StockEntry(this.species, this.quantity);
  final FishSpecies species;
  final int quantity;
}

enum StockingIssueType { schooling, minVolume, parameters, waterType, predation, finNipping, aggression, overstock, zones }

class StockingIssue {
  const StockingIssue({required this.severity, required this.type, required this.messagePl, required this.speciesIds});
  final Severity severity;
  final StockingIssueType type;
  final String messagePl;
  final List<String> speciesIds;

  String get key => '${type.name}:${(List.of(speciesIds)..sort()).join(',')}';
}

class ZoneBalance {
  const ZoneBalance({required this.top, required this.middle, required this.bottom});
  final double top;
  final double middle;
  final double bottom;

  double of(SwimmingZone z) => switch (z) {
        SwimmingZone.top => top,
        SwimmingZone.middle => middle,
        SwimmingZone.bottom => bottom,
        SwimmingZone.all => (top + middle + bottom) / 3,
      };
}

class StockingReport {
  const StockingReport({
    required this.bioloadPct,
    required this.usedUnits,
    required this.capacityUnits,
    required this.zones,
    required this.issues,
    required this.thresholds,
    required this.totalIndividuals,
  });

  final double bioloadPct;
  final double usedUnits;
  final double capacityUnits;
  final ZoneBalance zones;
  final List<StockingIssue> issues;
  final ThresholdSet thresholds;
  final int totalIndividuals;

  Severity get worstSeverity =>
      issues.fold(Severity.info, (s, i) => i.severity.index > s.index ? i.severity : s);
}

class StockingSuggestion {
  const StockingSuggestion({
    required this.species,
    required this.qtyMin,
    required this.qtyMax,
    required this.bioloadImpactPct,
    required this.reasonsPl,
    required this.score,
  });

  final FishSpecies species;
  final int qtyMin;
  final int qtyMax;
  final double bioloadImpactPct;
  final List<String> reasonsPl;
  final double score;

  String get quantityLabelPl => species.isSchooling
      ? 'Zalecana ławica: $qtyMin–$qtyMax szt.'
      : (qtyMin == qtyMax ? 'Zalecane: $qtyMin szt.' : 'Zalecane: $qtyMin–$qtyMax szt.');
}

class WhatIfResult {
  const WhatIfResult({required this.before, required this.after, required this.newIssues});
  final StockingReport before;
  final StockingReport after;
  final List<StockingIssue> newIssues;

  bool get isSafe => newIssues.every((i) => i.severity == Severity.info);
  double get bioloadDelta => after.bioloadPct - before.bioloadPct;
}

/// Bioload, zone balance and compatibility calculator.
class StockingEngine {
  const StockingEngine._();

  /// Bioload units a tank can carry per liter of water at baseline filtration.
  static const double unitsPerLiter = 0.5;

  static double filterFactor(String description) {
    final d = description.toLowerCase();
    if (d.contains('kubeł') || d.contains('kubel') || d.contains('canister') || d.contains('sump')) return 1.25;
    if (d.contains('gąbk') || d.contains('gabk') || d.contains('sponge')) return 0.7;
    if (d.contains('kaskad') || d.contains('hob')) return 0.9;
    if (d.contains('wewn')) return 0.85;
    return 1.0;
  }

  static double plantFactor(PlantDensity d) => switch (d) {
        PlantDensity.heavy => 1.1,
        PlantDensity.medium => 1.05,
        _ => 1.0,
      };

  static double capacityUnits(Aquarium a) =>
      a.volumeLiters * unitsPerLiter * filterFactor(a.filterDescription) * plantFactor(a.plantDensity);

  static StockingReport analyze(Aquarium a, List<StockEntry> stock) {
    final entries = _merge(stock);
    final capacity = math.max(1.0, capacityUnits(a));
    final used = entries.fold<double>(0, (s, e) => s + e.species.bioloadScore * e.quantity);
    final bioload = used / capacity * 100;
    final thresholds = ThresholdCalculator.compute(
      tankType: a.tankType,
      co2Enabled: a.co2Enabled,
      species: entries.map((e) => e.species).toList(),
    );

    final issues = <StockingIssue>[];

    // Overstocking.
    if (bioload > 100) {
      issues.add(StockingIssue(
        severity: Severity.critical,
        type: StockingIssueType.overstock,
        messagePl: 'Zbiornik jest przerybiony – obciążenie biologiczne ${bioload.round()}%. Zmniejsz obsadę lub wzmocnij filtrację.',
        speciesIds: const [],
      ));
    } else if (bioload > 85) {
      issues.add(StockingIssue(
        severity: Severity.warning,
        type: StockingIssueType.overstock,
        messagePl: 'Wysokie obciążenie biologiczne (${bioload.round()}%). Zalecane częstsze podmiany wody.',
        speciesIds: const [],
      ));
    }

    for (final e in entries) {
      final s = e.species;
      // Water type.
      final tankMarine = a.isMarine;
      final speciesMarine = s.waterType == WaterType.marine;
      if (tankMarine != speciesMarine) {
        issues.add(StockingIssue(
          severity: Severity.critical,
          type: StockingIssueType.waterType,
          messagePl: '${s.polishName} to gatunek ${s.waterType.pl.toLowerCase()} – nie może żyć w tym zbiorniku.',
          speciesIds: [s.id],
        ));
      }
      // Minimum volume.
      if (a.volumeLiters < s.minTankLiters) {
        issues.add(StockingIssue(
          severity: a.volumeLiters < s.minTankLiters * 0.6 ? Severity.critical : Severity.warning,
          type: StockingIssueType.minVolume,
          messagePl: '${s.polishName} wymaga min. ${s.minTankLiters} l, a zbiornik ma ${a.volumeLiters.round()} l.',
          speciesIds: [s.id],
        ));
      }
      // Schooling minimums.
      if (s.minSchoolSize >= 3 && e.quantity < s.minSchoolSize) {
        final group = s.category == SpeciesCategory.shrimp ? 'Krewetki najlepiej czują się w kolonii' : 'Ryby ławicowe potrzebują grupy';
        issues.add(StockingIssue(
          severity: Severity.warning,
          type: StockingIssueType.schooling,
          messagePl: '${s.polishName}: ${e.quantity} szt. – $group min. ${s.minSchoolSize} szt.',
          speciesIds: [s.id],
        ));
      }
      // Solitary territorial species kept in numbers (e.g. betta males).
      if (s.temperament == Temperament.territorial && s.minSchoolSize == 1 && e.quantity > 1 && s.id == 'sp_betta') {
        issues.add(StockingIssue(
          severity: Severity.critical,
          type: StockingIssueType.aggression,
          messagePl: 'Samce bojownika walczą ze sobą – trzymaj tylko 1 samca (masz ${e.quantity}).',
          speciesIds: [s.id],
        ));
      }
    }

    // Parameter conflicts.
    for (final c in thresholds.conflicts) {
      issues.add(StockingIssue(
        severity: Severity.warning,
        type: StockingIssueType.parameters,
        messagePl: 'Konflikt parametrów (${c.param.pl}): ${c.lowSpecies.polishName} max ${_fmt(c.lowSpeciesMax)}, '
            '${c.highSpecies.polishName} min ${_fmt(c.highSpeciesMin)}.',
        speciesIds: [c.lowSpecies.id, c.highSpecies.id],
      ));
    }

    // Pairwise compatibility.
    for (final p in entries) {
      for (final q in entries) {
        if (identical(p, q) || p.species.id == q.species.id) continue;
        final ps = p.species;
        final qs = q.species;
        if (!ps.invertebrateSafe && qs.isInvertebrate && ps.category == SpeciesCategory.fish) {
          issues.add(StockingIssue(
            severity: qs.category == SpeciesCategory.shrimp ? Severity.critical : Severity.warning,
            type: StockingIssueType.predation,
            messagePl: '${ps.polishName} może zjadać: ${qs.polishName}.',
            speciesIds: [ps.id, qs.id],
          ));
        } else if (ps.category == SpeciesCategory.fish &&
            qs.category == SpeciesCategory.fish &&
            ps.temperament != Temperament.peaceful &&
            qs.maxLengthCm <= ps.maxLengthCm / 4) {
          issues.add(StockingIssue(
            severity: Severity.warning,
            type: StockingIssueType.predation,
            messagePl: '${ps.polishName} (do ${_fmt(ps.maxLengthCm)} cm) może polować na drobne ryby: ${qs.polishName}.',
            speciesIds: [ps.id, qs.id],
          ));
        }
        if (ps.finNipper && qs.longFinned) {
          issues.add(StockingIssue(
            severity: Severity.warning,
            type: StockingIssueType.finNipping,
            messagePl: '${ps.polishName} podgryza płetwy – zagrożenie dla: ${qs.polishName}.',
            speciesIds: [ps.id, qs.id],
          ));
        }
        if (ps.temperament == Temperament.aggressive && qs.temperament == Temperament.peaceful && qs.category == SpeciesCategory.fish) {
          issues.add(StockingIssue(
            severity: Severity.warning,
            type: StockingIssueType.aggression,
            messagePl: '${ps.polishName} jest agresywny wobec spokojnych ryb, takich jak ${qs.polishName}.',
            speciesIds: [ps.id, qs.id],
          ));
        } else if (ps.temperament == Temperament.territorial && qs.longFinned && qs.category == SpeciesCategory.fish) {
          issues.add(StockingIssue(
            severity: Severity.warning,
            type: StockingIssueType.aggression,
            messagePl: '${ps.polishName} może atakować długopłetwe ryby: ${qs.polishName}.',
            speciesIds: [ps.id, qs.id],
          ));
        }
      }
    }

    final zones = _zones(entries);
    final fishCount = entries.where((e) => e.species.category == SpeciesCategory.fish).length;
    if (fishCount >= 2 && a.volumeLiters >= 54) {
      for (final z in [SwimmingZone.top, SwimmingZone.middle, SwimmingZone.bottom]) {
        if (zones.of(z) < 0.01) {
          issues.add(StockingIssue(
            severity: Severity.info,
            type: StockingIssueType.zones,
            messagePl: 'Strefa „${z.pl}” jest niezasiedlona – możesz dodać gatunki pływające w tej strefie.',
            speciesIds: const [],
          ));
        }
      }
    }

    return StockingReport(
      bioloadPct: bioload,
      usedUnits: used,
      capacityUnits: capacity,
      zones: zones,
      issues: _dedupe(issues),
      thresholds: thresholds,
      totalIndividuals: entries.fold(0, (s, e) => s + e.quantity),
    );
  }

  static WhatIfResult whatIf(Aquarium a, List<StockEntry> stock, FishSpecies species, int quantity) {
    final before = analyze(a, stock);
    final after = analyze(a, [...stock, StockEntry(species, quantity)]);
    final beforeKeys = before.issues.map((i) => i.key).toSet();
    final newIssues = after.issues.where((i) => !beforeKeys.contains(i.key)).toList();
    return WhatIfResult(before: before, after: after, newIssues: newIssues);
  }

  /// Ranks compatible species for this tank.
  static List<StockingSuggestion> suggest(
    Aquarium a,
    List<StockEntry> stock,
    List<FishSpecies> catalog, {
    WaterReading? latest,
    int limit = 8,
  }) {
    final present = stock.map((e) => e.species.id).toSet();
    final before = analyze(a, stock);
    final out = <StockingSuggestion>[];
    for (final s in catalog) {
      if (present.contains(s.id)) continue;
      if ((s.waterType == WaterType.marine) != a.isMarine) continue;
      if (s.minTankLiters > a.volumeLiters) continue;
      if (a.tankType == TankType.quarantine) continue;
      final qtyMin = s.minSchoolSize >= 3 ? s.minSchoolSize : 1;
      final result = whatIf(a, stock, s, qtyMin);
      if (result.newIssues.any((i) => i.severity != Severity.info)) continue;
      if (result.after.bioloadPct > 85) continue;

      final reasons = <String>['Zgodny z obecną obsadą – brak konfliktów'];
      var score = 50.0;

      final temp = before.thresholds[WaterParam.temp];
      final ph = before.thresholds[WaterParam.ph];
      final tOverlap = _overlap(temp.min, temp.max, s.tempMinC, s.tempMaxC);
      final pOverlap = _overlap(ph.min, ph.max, s.phMin, s.phMax);
      score += 10 * tOverlap + 10 * pOverlap;
      reasons.add('Parametry: ${_fmt(s.tempMinC)}–${_fmt(s.tempMaxC)}°C, pH ${_fmt(s.phMin)}–${_fmt(s.phMax)}');

      if (latest?.tempC != null && latest?.ph != null) {
        final ok = latest!.tempC! >= s.tempMinC && latest.tempC! <= s.tempMaxC && latest.ph! >= s.phMin && latest.ph! <= s.phMax;
        if (ok) {
          score += 10;
          reasons.add('Pasuje do aktualnej wody (${_fmt(latest.tempC!)}°C, pH ${_fmt(latest.ph!)})');
        } else {
          score -= 15;
        }
      }

      if (s.swimmingZone != SwimmingZone.all && before.zones.of(s.swimmingZone) < 0.2) {
        score += 12;
        reasons.add('Zagospodaruje słabo zasiedloną strefę: ${s.swimmingZone.pl}');
      }
      if (s.careDifficulty == CareDifficulty.easy) {
        score += 6;
        reasons.add('Łatwy w utrzymaniu');
      } else if (s.careDifficulty == CareDifficulty.hard) {
        score -= 8;
      }
      if (a.tankType == TankType.planted && s.plantSafe) score += 4;
      if (a.tankType == TankType.shrimp && s.isInvertebrate) score += 15;

      // Max quantity limited by bioload headroom (target ≤ 80%).
      final headroomUnits = (0.8 * before.capacityUnits) - before.usedUnits;
      final byBioload = s.bioloadScore <= 0 ? 99 : (headroomUnits / s.bioloadScore).floor();
      final desiredMax = s.minSchoolSize >= 3 ? (qtyMin * 1.5).round() : 2;
      final qtyMax = math.max(qtyMin, math.min(desiredMax, byBioload));

      out.add(StockingSuggestion(
        species: s,
        qtyMin: qtyMin,
        qtyMax: qtyMax,
        bioloadImpactPct: result.bioloadDelta,
        reasonsPl: reasons,
        score: score,
      ));
    }
    out.sort((x, y) => y.score.compareTo(x.score));
    return out.take(limit).toList();
  }

  static List<StockEntry> _merge(List<StockEntry> stock) {
    final map = <String, StockEntry>{};
    for (final e in stock) {
      final prev = map[e.species.id];
      map[e.species.id] = StockEntry(e.species, (prev?.quantity ?? 0) + e.quantity);
    }
    return map.values.where((e) => e.quantity > 0).toList();
  }

  static ZoneBalance _zones(List<StockEntry> entries) {
    var top = 0.0, mid = 0.0, bot = 0.0;
    for (final e in entries) {
      final n = e.quantity.toDouble();
      switch (e.species.swimmingZone) {
        case SwimmingZone.top:
          top += n;
        case SwimmingZone.middle:
          mid += n;
        case SwimmingZone.bottom:
          bot += n;
        case SwimmingZone.all:
          top += n / 3;
          mid += n / 3;
          bot += n / 3;
      }
    }
    final total = top + mid + bot;
    if (total == 0) return const ZoneBalance(top: 0, middle: 0, bottom: 0);
    return ZoneBalance(top: top / total, middle: mid / total, bottom: bot / total);
  }

  static List<StockingIssue> _dedupe(List<StockingIssue> issues) {
    final seen = <String>{};
    final out = <StockingIssue>[];
    for (final i in issues) {
      final k = '${i.key}|${i.messagePl}';
      if (seen.add(k)) out.add(i);
    }
    out.sort((a, b) => b.severity.index.compareTo(a.severity.index));
    return out;
  }

  static double _overlap(double aMin, double aMax, double bMin, double bMax) {
    final lo = math.max(aMin, bMin);
    final hi = math.min(aMax, bMax);
    if (hi <= lo) return 0;
    final span = aMax - aMin;
    return span <= 0 ? 1 : ((hi - lo) / span).clamp(0, 1).toDouble();
  }

  static String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}
