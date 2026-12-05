import 'dart:math' as math;

import 'models.dart';

enum ParameterStatus { optimal, warning, critical }

enum TrendDirection { up, down, stable }

class NumericRange {
  const NumericRange({
    required this.min,
    required this.max,
    this.hasConflict = false,
    this.conflictNotePl,
  });

  final double min;
  final double max;
  final bool hasConflict;
  final String? conflictNotePl;

  bool contains(double value) => value >= min && value <= max;
}

class DynamicWaterThresholds {
  const DynamicWaterThresholds({
    required this.tempC,
    required this.ph,
    required this.ghDgh,
    required this.maxNh3MgL,
    required this.maxNo2MgL,
    required this.warningNo3MgL,
    required this.criticalNo3MgL,
    required this.minDissolvedO2MgL,
    this.salinityPpt,
    this.speciesConflictsPl = const [],
  });

  final NumericRange tempC;
  final NumericRange ph;
  final NumericRange ghDgh;
  final double maxNh3MgL;
  final double maxNo2MgL;
  final double warningNo3MgL;
  final double criticalNo3MgL;
  final double minDissolvedO2MgL;
  final NumericRange? salinityPpt;
  final List<String> speciesConflictsPl;
}

class ParameterEvaluation {
  const ParameterEvaluation({
    required this.key,
    required this.labelPl,
    required this.value,
    required this.unit,
    required this.status,
    required this.trend,
    required this.safeRangeLabelPl,
  });

  final String key;
  final String labelPl;
  final double value;
  final String unit;
  final ParameterStatus status;
  final TrendDirection trend;
  final String safeRangeLabelPl;
}

/// Story 3 (Sam): Surfaces measurement freshness (stale detection), missing context,
/// and exact data provenance so owners never mistake stale/single readings for certainty.
class WaterReadingContextReport {
  const WaterReadingContextReport({
    required this.isStale,
    required this.freshnessLabelPl,
    required this.dataBasisPl,
    required this.missingContextPl,
    required this.cautionNotePl,
    this.ageLabelPl,
    this.sourceLabelPl,
    this.readingsCount = 0,
    this.speciesCount = 0,
  });

  final bool isStale;

  /// Short facts for compact UI tiles (null when there are no readings).
  final String? ageLabelPl;
  final String? sourceLabelPl;
  final int readingsCount;
  final int speciesCount;
  final String freshnessLabelPl;
  final List<String> dataBasisPl;
  final List<String> missingContextPl;
  final String cautionNotePl;
}

/// Computes dynamic species-aware water parameter ranges and evaluates safety.
abstract final class WaterSafetyAnalyzer {
  static WaterReadingContextReport analyzeFreshnessAndContext({
    required Aquarium aquarium,
    required List<WaterReading> readings,
    required List<TankInhabitant> inhabitants,
    required List<UserContextLog> contextLogs,
    DateTime? now,
  }) {
    final clock = now ?? DateTime.now();
    final missing = <String>[];
    final basis = <String>[];

    if (readings.isEmpty) {
      return WaterReadingContextReport(
        isStale: true,
        freshnessLabelPl: 'Brak zapisanych pomiarów wody',
        dataBasisPl: ['Zbiornik: ${aquarium.name} (${aquarium.volumeLiters.round()} L)'],
        missingContextPl: const [
          'Brak jakiegokolwiek pomiaru wody — dodaj pierwszy test, aby ocenić parametry.',
        ],
        cautionNotePl:
            'Brak pomiarów nie oznacza, że woda jest bezpieczna. Wykonaj podstawowy pomiar NH₃, NO₂⁻, NO₃⁻ i pH.',
      );
    }

    final latest = readings.last;
    final age = clock.difference(latest.recordedAt);
    final isSensor = latest.source == ReadingSource.sensor;
    final staleThreshold =
        isSensor ? const Duration(hours: 6) : const Duration(hours: 72);
    final isStale = age > staleThreshold;

    final ageText = age.inMinutes < 60
        ? '${age.inMinutes} min temu'
        : (age.inHours < 48
            ? '${age.inHours} godz. temu'
            : '${age.inDays} dni temu');

    final sourceText = switch (latest.source) {
      ReadingSource.sensor => 'sensor automatyczny',
      ReadingSource.manual => 'test ręczny',
      ReadingSource.testStrip => 'pasek testowy (orientacyjny)',
    };

    final freshnessLabel = isStale
        ? 'Dane nieaktualne ($ageText • $sourceText)'
        : 'Świeży pomiar ($ageText • $sourceText)';

    basis.add(
      'Ostatni wpis: $ageText ($sourceText), historia: ${readings.length} pomiarów',
    );
    basis.add(
      'Kontekst zbiornika: ${aquarium.volumeLiters.round()} L, '
      '${inhabitants.isEmpty ? "brak zdefiniowanej obsady" : "${inhabitants.length} gatunków w obsadzie"}',
    );

    if (isStale) {
      missing.add(
        'Ostatni odczyt ma ponad ${isSensor ? "6 godzin" : "3 dni"} — nie traktuj go jako bieżącego stanu wody.',
      );
    }
    if (latest.source == ReadingSource.testStrip) {
      missing.add(
        'Ostatni pomiar pochodzi z paska testowego — przy niepokojącym wyniku zweryfikuj go dokładniejszym testem kropelkowym.',
      );
    }
    if (inhabitants.isEmpty) {
      missing.add(
        'Brak wpisanej obsady — wyświetlane zakresy są ogólne, a nie dopasowane do konkretnych gatunków.',
      );
    }
    if (readings.length < 2) {
      missing.add(
        'Tylko 1 zapisany pomiar — brak historii do oceny kierunku zmian (trendu).',
      );
    }
    final hasRecentWc = contextLogs.any(
      (c) =>
          c.category == ContextCategory.waterChange &&
          clock.difference(c.timestamp).inDays <= 14,
    );
    if (!hasRecentWc) {
      missing.add(
        'Brak wpisu o podmianie wody z ostatnich 14 dni w dzienniku kontekstu.',
      );
    }

    return WaterReadingContextReport(
      isStale: isStale,
      freshnessLabelPl: freshnessLabel,
      dataBasisPl: basis,
      missingContextPl: missing,
      ageLabelPl: ageText,
      sourceLabelPl: switch (latest.source) {
        ReadingSource.sensor => 'Sensor',
        ReadingSource.manual => 'Test ręczny',
        ReadingSource.testStrip => 'Pasek',
      },
      readingsCount: readings.length,
      speciesCount: inhabitants.length,
      cautionNotePl:
          'Pojedynczy niepokojący wynik może wynikać z błędu testu, przeterminowanego odczynnika lub pomylenia jednostek. '
          'Zanim podejmiesz radykalne kroki, powtórz pomiar i porównaj go z zachowaniem ryb.',
    );
  }
  /// Calculates the intersection of ideal ranges across all inhabitants in the tank.
  /// If inhabitants have incompatible ranges, returns the midpoint fallback and flags conflicts.
  static DynamicWaterThresholds calculateDynamicThresholds({
    required Aquarium aquarium,
    required List<TankInhabitant> inhabitants,
    required Map<String, FishSpecies> speciesById,
  }) {
    final activeSpecies = inhabitants
        .where((i) => i.quantity > 0)
        .map((i) => speciesById[i.speciesId])
        .whereType<FishSpecies>()
        .toList();

    final isMarine = aquarium.isMarine;

    if (activeSpecies.isEmpty) {
      return DynamicWaterThresholds(
        tempC: isMarine
            ? const NumericRange(min: 24.0, max: 27.0)
            : const NumericRange(min: 22.0, max: 26.0),
        ph: isMarine
            ? const NumericRange(min: 8.0, max: 8.4)
            : const NumericRange(min: 6.4, max: 7.5),
        ghDgh: isMarine
            ? const NumericRange(min: 8.0, max: 12.0)
            : const NumericRange(min: 4.0, max: 14.0),
        maxNh3MgL: 0.02,
        maxNo2MgL: 0.05,
        warningNo3MgL: isMarine ? 15.0 : 30.0,
        criticalNo3MgL: isMarine ? 30.0 : 50.0,
        minDissolvedO2MgL: 6.0,
        salinityPpt: isMarine ? const NumericRange(min: 33.0, max: 35.5) : null,
      );
    }

    final conflicts = <String>[];

    double tempMin = activeSpecies.map((s) => s.tempMinC).reduce(math.max);
    double tempMax = activeSpecies.map((s) => s.tempMaxC).reduce(math.min);
    bool tempConflict = false;
    String? tempConflictNote;
    if (tempMin > tempMax) {
      tempConflict = true;
      final avg = (tempMin + tempMax) / 2;
      tempConflictNote =
          'Konflikt temperatur w obsadzie (min. ${tempMin.toStringAsFixed(1)}°C > max. ${tempMax.toStringAsFixed(1)}°C).';
      conflicts.add(tempConflictNote);
      tempMin = avg - 1.0;
      tempMax = avg + 1.0;
    }

    double phMin = activeSpecies.map((s) => s.phMin).reduce(math.max);
    double phMax = activeSpecies.map((s) => s.phMax).reduce(math.min);
    bool phConflict = false;
    String? phConflictNote;
    if (phMin > phMax) {
      phConflict = true;
      final avg = (phMin + phMax) / 2;
      phConflictNote =
          'Konflikt pH między gatunkami (${phMin.toStringAsFixed(1)} vs ${phMax.toStringAsFixed(1)}).';
      conflicts.add(phConflictNote);
      phMin = avg - 0.3;
      phMax = avg + 0.3;
    }

    double ghMin = activeSpecies.map((s) => s.ghMin).reduce(math.max);
    double ghMax = activeSpecies.map((s) => s.ghMax).reduce(math.min);
    bool ghConflict = false;
    String? ghConflictNote;
    if (ghMin > ghMax) {
      ghConflict = true;
      final avg = (ghMin + ghMax) / 2;
      ghConflictNote =
          'Konflikt twardości GH w obsadzie (${ghMin.toStringAsFixed(0)} vs ${ghMax.toStringAsFixed(0)} °dGH).';
      conflicts.add(ghConflictNote);
      ghMin = math.max(1, avg - 2);
      ghMax = avg + 2;
    }

    final hasShrimp = activeSpecies.any(
      (s) => s.category == SpeciesCategory.shrimp,
    );

    return DynamicWaterThresholds(
      tempC: NumericRange(
        min: tempMin,
        max: tempMax,
        hasConflict: tempConflict,
        conflictNotePl: tempConflictNote,
      ),
      ph: NumericRange(
        min: phMin,
        max: phMax,
        hasConflict: phConflict,
        conflictNotePl: phConflictNote,
      ),
      ghDgh: NumericRange(
        min: ghMin,
        max: ghMax,
        hasConflict: ghConflict,
        conflictNotePl: ghConflictNote,
      ),
      maxNh3MgL: 0.02,
      maxNo2MgL: 0.05,
      warningNo3MgL: hasShrimp ? 20.0 : (isMarine ? 15.0 : 30.0),
      criticalNo3MgL: hasShrimp ? 35.0 : (isMarine ? 30.0 : 50.0),
      minDissolvedO2MgL: 6.0,
      salinityPpt: isMarine ? const NumericRange(min: 33.0, max: 35.5) : null,
      speciesConflictsPl: conflicts,
    );
  }

  static List<ParameterEvaluation> evaluateReading({
    required Aquarium aquarium,
    required WaterReading latest,
    WaterReading? previous,
    required DynamicWaterThresholds thresholds,
  }) {
    TrendDirection trend(double curr, double? prev, double eps) {
      if (prev == null) return TrendDirection.stable;
      final diff = curr - prev;
      if (diff > eps) return TrendDirection.up;
      if (diff < -eps) return TrendDirection.down;
      return TrendDirection.stable;
    }

    ParameterStatus evalRange(double value, NumericRange range, double tol) {
      if (range.contains(value)) return ParameterStatus.optimal;
      if (value >= range.min - tol && value <= range.max + tol) {
        return ParameterStatus.warning;
      }
      return ParameterStatus.critical;
    }

    final nh3Status = latest.nh3MgL >= 0.25
        ? ParameterStatus.critical
        : (latest.nh3MgL > thresholds.maxNh3MgL
            ? ParameterStatus.warning
            : ParameterStatus.optimal);

    final no2Status = latest.no2MgL >= 0.2
        ? ParameterStatus.critical
        : (latest.no2MgL > thresholds.maxNo2MgL
            ? ParameterStatus.warning
            : ParameterStatus.optimal);

    final no3Status = latest.no3MgL >= thresholds.criticalNo3MgL
        ? ParameterStatus.critical
        : (latest.no3MgL >= thresholds.warningNo3MgL
            ? ParameterStatus.warning
            : ParameterStatus.optimal);

    final o2Status = latest.dissolvedO2MgL < 4.5
        ? ParameterStatus.critical
        : (latest.dissolvedO2MgL < thresholds.minDissolvedO2MgL
            ? ParameterStatus.warning
            : ParameterStatus.optimal);

    final list = <ParameterEvaluation>[
      ParameterEvaluation(
        key: 'tempC',
        labelPl: 'Temperatura',
        value: latest.tempC,
        unit: '°C',
        status: evalRange(latest.tempC, thresholds.tempC, 1.5),
        trend: trend(latest.tempC, previous?.tempC, 0.2),
        safeRangeLabelPl:
            '${thresholds.tempC.min.toStringAsFixed(1)}–${thresholds.tempC.max.toStringAsFixed(1)} °C',
      ),
      ParameterEvaluation(
        key: 'ph',
        labelPl: 'pH',
        value: latest.ph,
        unit: 'pH',
        status: evalRange(latest.ph, thresholds.ph, 0.4),
        trend: trend(latest.ph, previous?.ph, 0.08),
        safeRangeLabelPl:
            '${thresholds.ph.min.toStringAsFixed(1)}–${thresholds.ph.max.toStringAsFixed(1)}',
      ),
      ParameterEvaluation(
        key: 'nh3MgL',
        labelPl: 'Amoniak (NH₃/NH₄⁺)',
        value: latest.nh3MgL,
        unit: 'mg/L',
        status: nh3Status,
        trend: trend(latest.nh3MgL, previous?.nh3MgL, 0.02),
        safeRangeLabelPl: '0.00 mg/L',
      ),
      ParameterEvaluation(
        key: 'no2MgL',
        labelPl: 'Azotyny (NO₂⁻)',
        value: latest.no2MgL,
        unit: 'mg/L',
        status: no2Status,
        trend: trend(latest.no2MgL, previous?.no2MgL, 0.02),
        safeRangeLabelPl: '0.00 mg/L',
      ),
      ParameterEvaluation(
        key: 'no3MgL',
        labelPl: 'Azotany (NO₃⁻)',
        value: latest.no3MgL,
        unit: 'mg/L',
        status: no3Status,
        trend: trend(latest.no3MgL, previous?.no3MgL, 1.5),
        safeRangeLabelPl: '< ${thresholds.warningNo3MgL.toStringAsFixed(0)} mg/L',
      ),
      ParameterEvaluation(
        key: 'ghDgh',
        labelPl: 'Twardość ogólna (GH)',
        value: latest.ghDgh,
        unit: '°dGH',
        status: evalRange(latest.ghDgh, thresholds.ghDgh, 3.0),
        trend: trend(latest.ghDgh, previous?.ghDgh, 0.5),
        safeRangeLabelPl:
            '${thresholds.ghDgh.min.toStringAsFixed(0)}–${thresholds.ghDgh.max.toStringAsFixed(0)} °dGH',
      ),
      ParameterEvaluation(
        key: 'khDkh',
        labelPl: 'Twardość węglanowa (KH)',
        value: latest.khDkh,
        unit: '°dKH',
        status: latest.khDkh < 1.5
            ? ParameterStatus.warning
            : ParameterStatus.optimal,
        trend: trend(latest.khDkh, previous?.khDkh, 0.5),
        safeRangeLabelPl: '2–8 °dKH',
      ),
      ParameterEvaluation(
        key: 'tdsPpm',
        labelPl: 'TDS',
        value: latest.tdsPpm,
        unit: 'ppm',
        status: latest.tdsPpm > 500
            ? ParameterStatus.warning
            : ParameterStatus.optimal,
        trend: trend(latest.tdsPpm, previous?.tdsPpm, 5.0),
        safeRangeLabelPl: aquarium.isMarine ? '—' : '120–380 ppm',
      ),
      ParameterEvaluation(
        key: 'dissolvedO2MgL',
        labelPl: 'Tlen rozpuszczony (O₂)',
        value: latest.dissolvedO2MgL,
        unit: 'mg/L',
        status: o2Status,
        trend: trend(latest.dissolvedO2MgL, previous?.dissolvedO2MgL, 0.2),
        safeRangeLabelPl: '> 6.0 mg/L',
      ),
    ];

    if (aquarium.co2Enabled) {
      final co2Status = latest.co2Ppm > 35
          ? ParameterStatus.critical
          : (latest.co2Ppm > 30 || latest.co2Ppm < 12
              ? ParameterStatus.warning
              : ParameterStatus.optimal);
      list.add(
        ParameterEvaluation(
          key: 'co2Ppm',
          labelPl: 'CO₂ (rośliny)',
          value: latest.co2Ppm,
          unit: 'ppm',
          status: co2Status,
          trend: trend(latest.co2Ppm, previous?.co2Ppm, 1.0),
          safeRangeLabelPl: '15–30 ppm',
        ),
      );
    }

    if (aquarium.isMarine && thresholds.salinityPpt != null) {
      list.add(
        ParameterEvaluation(
          key: 'salinityPpt',
          labelPl: 'Zasolenie',
          value: latest.salinityPpt,
          unit: 'ppt',
          status: evalRange(latest.salinityPpt, thresholds.salinityPpt!, 1.5),
          trend: trend(latest.salinityPpt, previous?.salinityPpt, 0.3),
          safeRangeLabelPl: '33.0–35.5 ppt',
        ),
      );
    }

    return list;
  }
}
