import 'dart:math' as math;

import 'models.dart';

class StockingWarning {
  const StockingWarning({
    required this.severity,
    required this.titlePl,
    required this.detailPl,
  });

  final AlertSeverity severity;
  final String titlePl;
  final String detailPl;
}

class SwimmingZoneDistribution {
  const SwimmingZoneDistribution({
    required this.topCount,
    required this.middleCount,
    required this.bottomCount,
  });

  final int topCount;
  final int middleCount;
  final int bottomCount;

  int get total => topCount + middleCount + bottomCount;
}

class StockingReport {
  const StockingReport({
    required this.bioloadPct,
    required this.totalAnimals,
    required this.speciesCount,
    required this.zones,
    required this.warnings,
  });

  final double bioloadPct;
  final int totalAnimals;
  final int speciesCount;
  final SwimmingZoneDistribution zones;
  final List<StockingWarning> warnings;

  bool get hasCriticalConflict =>
      warnings.any((w) => w.severity == AlertSeverity.critical);
}

class SuggestedSpeciesMatch {
  const SuggestedSpeciesMatch({
    required this.species,
    required this.recommendedQuantity,
    required this.projectedBioloadIncreasePct,
    required this.fitScore,
    required this.whyFitsPl,
  });

  final FishSpecies species;
  final int recommendedQuantity;
  final double projectedBioloadIncreasePct;
  final int fitScore;
  final String whyFitsPl;
}

/// Deterministic stocking compatibility, bioload, and smart recommendation engine.
abstract final class StockingCalculator {
  /// Calculates effective biological capacity points from volume, filtration, and plants.
  static double tankBioCapacity(Aquarium aquarium) {
    var capacity = math.max(8.0, aquarium.volumeLiters * 0.42);
    final filterLower = aquarium.filterDescription.toLowerCase();
    if (filterLower.contains('kubełk') || filterLower.contains('sump')) {
      capacity *= 1.18;
    }
    switch (aquarium.plantDensity) {
      case PlantDensity.heavy:
        capacity *= 1.15;
      case PlantDensity.medium:
        capacity *= 1.07;
      case PlantDensity.low:
      case PlantDensity.none:
        break;
    }
    return capacity;
  }

  /// Evaluates current (or simulated what-if) stocking list for an aquarium.
  static StockingReport evaluate({
    required Aquarium aquarium,
    required List<TankInhabitant> inhabitants,
    required Map<String, FishSpecies> speciesById,
    WaterReading? latestWater,
  }) {
    final warnings = <StockingWarning>[];
    double totalBioload = 0;
    int totalAnimals = 0;
    int top = 0;
    int middle = 0;
    int bottom = 0;

    final resolved = <(TankInhabitant, FishSpecies)>[];
    for (final inh in inhabitants) {
      if (inh.quantity <= 0) continue;
      final sp = speciesById[inh.speciesId];
      if (sp == null) continue;
      resolved.add((inh, sp));
      totalBioload += sp.bioloadScore * inh.quantity;
      totalAnimals += inh.quantity;
      switch (sp.swimmingZone) {
        case SwimmingZone.top:
          top += inh.quantity;
        case SwimmingZone.middle:
          middle += inh.quantity;
        case SwimmingZone.bottom:
          bottom += inh.quantity;
        case SwimmingZone.all:
          middle += inh.quantity;
      }
    }

    final capacity = tankBioCapacity(aquarium);
    final bioloadPct =
        double.parse(((totalBioload / capacity) * 100).clamp(0, 200).toStringAsFixed(1));

    if (bioloadPct > 100) {
      warnings.add(
        StockingWarning(
          severity: AlertSeverity.critical,
          titlePl: 'Przekroczone obciążenie biologiczne (${bioloadPct.toStringAsFixed(0)}%)',
          detailPl:
              'Obsada przekracza wydajność biologiczną zbiornika ${aquarium.volumeLiters.toStringAsFixed(0)} L. '
              'Grozi to skokami amoniaku i azotanów — ogranicz obsadę lub zwiększ filtrację i podmiany.',
        ),
      );
    } else if (bioloadPct > 85) {
      warnings.add(
        StockingWarning(
          severity: AlertSeverity.warning,
          titlePl: 'Wysokie obciążenie biologiczne (${bioloadPct.toStringAsFixed(0)}%)',
          detailPl:
              'Zbiornik zbliża się do górnego limitu obsady. Unikaj dokładania dużych ryb.',
        ),
      );
    }

    final hasShrimp = resolved.any(
      (e) => e.$2.category == SpeciesCategory.shrimp,
    );
    final hasLongFinFish = resolved.any(
      (e) =>
          e.$2.id == 'bojownik_wspanialy' ||
          e.$2.id == 'skalar_zaglowiec' ||
          e.$2.id == 'gupik_pawie_oczko',
    );

    for (final (inh, sp) in resolved) {
      // Water type match
      final expectsMarine = aquarium.isMarine;
      if (expectsMarine && sp.waterType != WaterType.marine) {
        warnings.add(
          StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Niezgodny typ wody: ${sp.polishName}',
            detailPl: 'Gatunek słodkowodny nie może żyć w akwarium morskim.',
          ),
        );
      } else if (!expectsMarine && sp.waterType == WaterType.marine) {
        warnings.add(
          StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Niezgodny typ wody: ${sp.polishName}',
            detailPl: 'Gatunek morski wymaga wody słonej (33–35 ppt).',
          ),
        );
      }

      // Minimum tank volume
      if (aquarium.volumeLiters < sp.minTankLiters &&
          aquarium.tankType != TankType.quarantine) {
        warnings.add(
          StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Za mały zbiornik dla: ${sp.polishName}',
            detailPl:
                'Minimalny zalecany litraż to ${sp.minTankLiters.toStringAsFixed(0)} L '
                '(obecny zbiornik ma ${aquarium.volumeLiters.toStringAsFixed(0)} L).',
          ),
        );
      }

      // Schooling minimum check
      if (sp.minSchoolSize >= 4 && inh.quantity < sp.minSchoolSize) {
        warnings.add(
          StockingWarning(
            severity: AlertSeverity.warning,
            titlePl: 'Za mała ławica: ${sp.polishName} (${inh.quantity} szt.)',
            detailPl:
                'To ryba ławicowa — zalecane minimum to ${sp.minSchoolSize} szt., aby uniknąć stresu i płochliwości.',
          ),
        );
      }

      // Multiple Betta males warning
      if (sp.id == 'bojownik_wspanialy' && inh.quantity > 1) {
        warnings.add(
          const StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Konflikt terytorialny: Bojownik Wspaniały',
            detailPl:
                'Nie trzymaj kilku samców bojownika w jednym zbiorniku — prowadzi to do walk.',
          ),
        );
      }

      // Fin nipper vs long-fin fish (e.g. Brzanka sumatrzańska + Bojownik/Skalar)
      if (sp.id == 'brzanka_sumatrzanska' && hasLongFinFish) {
        warnings.add(
          const StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Konflikt: Brzanka Sumatrzańska podgryza długie płetwy',
            detailPl:
                'Brzanki sumatrzańskie agresywnie obgryzają płetwy bojowników, skalarów i gupików.',
          ),
        );
      }

      // Predator vs Shrimp conflict
      if (!sp.invertebrateSafe && hasShrimp) {
        final isSevere = sp.id == 'skalar_zaglowiec' ||
            sp.id == 'bocja_wspaniala' ||
            sp.id == 'brzanka_sumatrzanska';
        warnings.add(
          StockingWarning(
            severity: isSevere ? AlertSeverity.critical : AlertSeverity.warning,
            titlePl: 'Ryzyko dla krewetek: ${sp.polishName}',
            detailPl: isSevere
                ? '${sp.polishName} aktywnie poluje na krewetki karłowate — połączenie jest niebezpieczne.'
                : '${sp.polishName} może podjadać młode krewetki. Zapewnij gęste mchy i kryjówki.',
          ),
        );
      }

      // Water parameter mismatch against current tank water
      if (latestWater != null) {
        if (latestWater.tempC < sp.tempMinC - 0.5 ||
            latestWater.tempC > sp.tempMaxC + 0.5) {
          warnings.add(
            StockingWarning(
              severity: AlertSeverity.warning,
              titlePl: 'Temperatura poza zakresem dla: ${sp.polishName}',
              detailPl:
                  'Obecna temp. ${latestWater.tempC.toStringAsFixed(1)}°C, '
                  'wymagane ${sp.tempMinC.toStringAsFixed(0)}–${sp.tempMaxC.toStringAsFixed(0)}°C.',
            ),
          );
        }
        if (latestWater.ph < sp.phMin - 0.2 || latestWater.ph > sp.phMax + 0.2) {
          warnings.add(
            StockingWarning(
              severity: AlertSeverity.warning,
              titlePl: 'pH poza zakresem dla: ${sp.polishName}',
              detailPl:
                  'Obecne pH ${latestWater.ph.toStringAsFixed(1)}, '
                  'wymagane ${sp.phMin.toStringAsFixed(1)}–${sp.phMax.toStringAsFixed(1)}.',
            ),
          );
        }
      }
    }

    // Cross-species parameter overlap check
    if (resolved.length >= 2) {
      final minT = resolved.map((e) => e.$2.tempMinC).reduce(math.max);
      final maxT = resolved.map((e) => e.$2.tempMaxC).reduce(math.min);
      if (minT > maxT) {
        warnings.add(
          StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Brak wspólnego zakresu temperatur w obsadzie',
            detailPl:
                'Gatunki w zbiorniku mają sprzeczne wymagania temperaturowe '
                '(min. ${minT.toStringAsFixed(0)}°C vs max. ${maxT.toStringAsFixed(0)}°C).',
          ),
        );
      }

      final minPh = resolved.map((e) => e.$2.phMin).reduce(math.max);
      final maxPh = resolved.map((e) => e.$2.phMax).reduce(math.min);
      if (minPh > maxPh) {
        warnings.add(
          StockingWarning(
            severity: AlertSeverity.critical,
            titlePl: 'Brak wspólnego zakresu pH w obsadzie',
            detailPl:
                'Gatunki wymagają sprzecznego odczynu wody '
                '(min. ${minPh.toStringAsFixed(1)} vs max. ${maxPh.toStringAsFixed(1)}).',
          ),
        );
      }
    }

    return StockingReport(
      bioloadPct: bioloadPct,
      totalAnimals: totalAnimals,
      speciesCount: resolved.length,
      zones: SwimmingZoneDistribution(
        topCount: top,
        middleCount: middle,
        bottomCount: bottom,
      ),
      warnings: warnings,
    );
  }

  /// Generates ranked compatible species suggestions tailored to the active aquarium.
  static List<SuggestedSpeciesMatch> suggestCompatibleSpecies({
    required Aquarium aquarium,
    required List<TankInhabitant> currentInhabitants,
    required List<FishSpecies> catalog,
    WaterReading? latestWater,
  }) {
    final speciesById = {for (final s in catalog) s.id: s};
    final existingIds = currentInhabitants.map((i) => i.speciesId).toSet();
    final currentReport = evaluate(
      aquarium: aquarium,
      inhabitants: currentInhabitants,
      speciesById: speciesById,
      latestWater: latestWater,
    );

    final matches = <SuggestedSpeciesMatch>[];

    for (final candidate in catalog) {
      if (existingIds.contains(candidate.id)) continue;
      if (aquarium.isMarine != (candidate.waterType == WaterType.marine)) {
        continue;
      }
      if (aquarium.volumeLiters < candidate.minTankLiters) continue;

      final qty = math.max(1, candidate.minSchoolSize);
      final simulated = [
        ...currentInhabitants,
        TankInhabitant(
          id: 'sim_${candidate.id}',
          aquariumId: aquarium.id,
          speciesId: candidate.id,
          quantity: qty,
          addedAt: DateTime.now(),
          discoverySource: DiscoverySource.manual,
          healthState: InhabitantHealthState.healthy,
        ),
      ];

      final nextReport = evaluate(
        aquarium: aquarium,
        inhabitants: simulated,
        speciesById: speciesById,
        latestWater: latestWater,
      );

      final addedCritical = nextReport.warnings
          .where((w) => w.severity == AlertSeverity.critical)
          .length -
          currentReport.warnings
              .where((w) => w.severity == AlertSeverity.critical)
              .length;

      if (addedCritical > 0) continue;

      final bioloadDelta =
          double.parse((nextReport.bioloadPct - currentReport.bioloadPct).toStringAsFixed(1));
      if (nextReport.bioloadPct > 98) continue;

      // Compute fit score & reason in Polish
      int score = 88;
      final reasons = <String>[];
      if (candidate.swimmingZone == SwimmingZone.top &&
          currentReport.zones.topCount == 0) {
        score += 8;
        reasons.add('uzupełnia wolną strefę górną');
      } else if (candidate.swimmingZone == SwimmingZone.bottom &&
          currentReport.zones.bottomCount == 0) {
        score += 8;
        reasons.add('ożywia strefę denną');
      } else if (candidate.swimmingZone == SwimmingZone.middle &&
          currentReport.zones.middleCount == 0) {
        score += 7;
        reasons.add('wypełnia strefę środkową');
      }

      if (candidate.category == SpeciesCategory.shrimp ||
          candidate.category == SpeciesCategory.snail ||
          candidate.id == 'otosek_przyujsciowy') {
        score += 4;
        reasons.add('pomaga kontrolować glony');
      }

      if (latestWater != null &&
          latestWater.tempC >= candidate.tempMinC &&
          latestWater.tempC <= candidate.tempMaxC &&
          latestWater.ph >= candidate.phMin &&
          latestWater.ph <= candidate.phMax) {
        score += 5;
        reasons.add('idealnie pasuje do obecnych parametrów wody');
      }

      if (reasons.isEmpty) {
        reasons.add('zgodny temperamentalnie i litrażowo z obecną obsadą');
      }

      matches.add(
        SuggestedSpeciesMatch(
          species: candidate,
          recommendedQuantity: qty,
          projectedBioloadIncreasePct: bioloadDelta,
          fitScore: score.clamp(60, 99),
          whyFitsPl: reasons.join(', '),
        ),
      );
    }

    matches.sort((a, b) => b.fitScore.compareTo(a.fitScore));
    return matches;
  }
}
