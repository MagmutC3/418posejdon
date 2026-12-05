import 'models.dart';

class SetupCheckReason {
  const SetupCheckReason({
    required this.titlePl,
    required this.whyItMattersPl,
    required this.isTankSpecific,
  });

  final String titlePl;
  final String whyItMattersPl;
  final bool isTankSpecific;
}

class SetupAssistantInterpretation {
  const SetupAssistantInterpretation({
    required this.rawInputPl,
    required this.inferredNamePl,
    required this.inferredVolumeLiters,
    required this.volumeWasGuessed,
    required this.inferredTankType,
    required this.inferredWaterSource,
    required this.matchedSpecies,
    required this.importantUnknownsPl,
    required this.checksWithReasons,
    required this.furtherResearchNotesPl,
    required this.honestDisclaimerPl,
  });

  final String rawInputPl;
  final String inferredNamePl;
  final double inferredVolumeLiters;
  final bool volumeWasGuessed;
  final TankType inferredTankType;
  final WaterSource inferredWaterSource;
  final List<FishSpecies> matchedSpecies;
  final List<String> importantUnknownsPl;
  final List<SetupCheckReason> checksWithReasons;
  final List<String> furtherResearchNotesPl;
  final String honestDisclaimerPl;
}

/// Story 2 (Maya): Everyday-language tank setup interpreter & honest beginner guide.
abstract final class BeginnerSetupAssistant {
  static const String disclaimerPl =
      'Ważne: Ta lista i wskazówki pomagają uniknąć typowych błędów początkujących, '
      'ale nie gwarantują bezpiecznego ani bezproblemowego akwarium. '
      'Każdy zbiornik dojrzewa indywidualnie i wymaga własnej weryfikacji parametrów przed wpuszczeniem zwierząt.';

  /// Parses an everyday Polish description into reviewable assumptions, unknowns,
  /// tank-specific vs general checks, and compatibility research prompts.
  static SetupAssistantInterpretation interpret({
    required String userDescriptionPl,
    required List<FishSpecies> catalog,
    double? overrideVolumeLiters,
    TankType? overrideTankType,
    WaterSource? overrideWaterSource,
    List<FishSpecies>? overrideSpecies,
  }) {
    final lower = userDescriptionPl.toLowerCase();

    // 1. Volume extraction (e.g. "60l", "60 litrów", "120 L")
    double volume = overrideVolumeLiters ?? 60.0;
    bool volumeGuessed = overrideVolumeLiters == null;
    if (overrideVolumeLiters == null) {
      final litMatch = RegExp(r'(\d{2,4})\s*(l\b|litr)').firstMatch(lower);
      if (litMatch != null) {
        final parsed = double.tryParse(litMatch.group(1)!);
        if (parsed != null && parsed >= 10 && parsed <= 2000) {
          volume = parsed;
          volumeGuessed = false;
        }
      }
    }

    // 2. Tank type inference
    TankType tankType = overrideTankType ?? TankType.freshwater;
    if (overrideTankType == null) {
      if (lower.contains('morsk') ||
          lower.contains('rafow') ||
          lower.contains('słon') ||
          lower.contains('błazen')) {
        tankType = TankType.marine;
      } else if (lower.contains('krewetkarium') ||
          (lower.contains('krewetk') && !lower.contains('neon') && !lower.contains('ryb'))) {
        tankType = TankType.shrimp;
      } else if (lower.contains('roślin') || lower.contains('co2')) {
        tankType = TankType.planted;
      } else if (lower.contains('biotop') || lower.contains('amazon')) {
        tankType = TankType.biotope;
      }
    }

    // 3. Water source inference
    WaterSource waterSource = overrideWaterSource ?? WaterSource.tap;
    bool waterSourceMentioned = overrideWaterSource != null;
    if (overrideWaterSource == null) {
      if (lower.contains('ro') || lower.contains('osmo')) {
        waterSource = WaterSource.roRemineralized;
        waterSourceMentioned = true;
      } else if (lower.contains('kran')) {
        waterSource = WaterSource.tap;
        waterSourceMentioned = true;
      }
    }

    // 4. Match species mentioned in everyday Polish
    final matched = overrideSpecies ?? _matchSpeciesFromText(lower, catalog);

    // 5. Identify important unknowns explicitly
    final unknowns = <String>[];
    if (volumeGuessed) {
      unknowns.add(
        'Nie podano dokładnego litrażu — przyjęto wstępnie ${volume.round()} L (popraw powyżej, jeśli planujesz inny wymiar).',
      );
    }
    if (!waterSourceMentioned) {
      unknowns.add(
        'Nieznane źródło i twardość wody (pH, GH, KH kranówki w Twojej miejscowości) — ma to kluczowy wpływ na dobór ryb.',
      );
    }
    if (!lower.contains('filtr')) {
      unknowns.add(
        'Nieznany typ i wydajność filtra — od powierzchni wkładów biologicznych zależy stabilność cyklu azotowego.',
      );
    }
    if (matched.isEmpty) {
      unknowns.add(
        'Nie wskazano jeszcze konkretnych gatunków — bez planowanej obsady poniższe wskazówki mają charakter wyłącznie ogólny.',
      );
    }
    if (!lower.contains('grzał') && !lower.contains('temp')) {
      unknowns.add(
        'Brak informacji o ogrzewaniu i temperaturze w pomieszczeniu — wiele gatunków tropikalnych wymaga stabilnej grzałki z termostatem.',
      );
    }

    // 6. Distinguish General vs Tank-Specific checks + explain WHY each matters
    final checks = <SetupCheckReason>[
      const SetupCheckReason(
        titlePl: 'Ogólne: Dojrzewanie cyklu azotowego (zwykle 3–5 tygodni przed rybami)',
        whyItMattersPl:
            'W świeżym akwarium brakuje bakterii rozkładających toksyczny amoniak (NH₃) i azotyny (NO₂⁻). '
            'Wpuszczenie ryb pierwszego dnia to najczęstsza przyczyna strat u początkujących.',
        isTankSpecific: false,
      ),
      const SetupCheckReason(
        titlePl: 'Ogólne: Testy kropelkowe NH₃/NH₄⁺, NO₂⁻, NO₃⁻ i pH przed zakupem zwierząt',
        whyItMattersPl:
            'Woda może wyglądać krystalicznie czysto mimo śmiertelnego poziomu azotynów. '
            'Testy pozwalają sprawdzić fakt, zamiast zgadywać na oko.',
        isTankSpecific: false,
      ),
      SetupCheckReason(
        titlePl: tankType == TankType.marine
            ? 'Dla Twojego zbiornika morskiego (${volume.round()} L): refraktometr, sól morska i woda RO/DI'
            : 'Dla Twojego zbiornika (${volume.round()} L): sprawdź parametry wody źródłowej (pH, GH, KH)',
        whyItMattersPl: tankType == TankType.marine
            ? 'Zwierzęta morskie są skrajnie wrażliwe na wahania zasolenia (33–35 ppt) oraz zanieczyszczenia z wody kranowej.'
            : 'Zamiast walczyć chemią ze zmianą pH, najbezpieczniej dobrać gatunki naturalnie pasujące do wody, którą masz w domu.',
        isTankSpecific: true,
      ),
    ];

    if (matched.isNotEmpty) {
      checks.add(
        SetupCheckReason(
          titlePl:
              'Dla planowanej obsady (${matched.map((s) => s.polishName).join(', ')}): zweryfikuj litraż i wymagania gatunkowe',
          whyItMattersPl:
              'Różne gatunki mają odmienne potrzeby temperaturowe, twardości wody, wielkości stada i temperamentu.',
          isTankSpecific: true,
        ),
      );
    }

    // 7. Highlight where compatibility / setup needs further research
    final research = <String>[];
    for (final sp in matched) {
      if (volume < sp.minTankLiters) {
        research.add(
          '${sp.polishName}: planowane ${volume.round()} L może być za małe (zwykle zaleca się min. ${sp.minTankLiters.round()} L) — sprawdź dokładne wymagania przed zakupem.',
        );
      }
      if (sp.careDifficulty == CareDifficulty.hard) {
        research.add(
          '${sp.polishName}: gatunek wymagający — warto doczytać o stabilizacji parametrów i doświadczeniu przed jego wyborem.',
        );
      }
      if (sp.minSchoolSize >= 6) {
        research.add(
          '${sp.polishName}: to ryba ławicowa (zwykle min. ${sp.minSchoolSize} szt.) — sprawdź, czy zbiornik pomieści pełną grupę.',
        );
      }
    }

    final hasShrimp = matched.any((s) => s.category == SpeciesCategory.shrimp);
    for (final sp in matched) {
      if (hasShrimp && !sp.invertebrateSafe) {
        research.add(
          'Potencjalny konflikt: ${sp.polishName} + krewetki — doczytaj o ryzyku polowania na młode krewetki i potrzebie gęstych kryjówek.',
        );
      }
    }

    if (matched.any((s) => s.waterType == WaterType.marine) &&
        tankType != TankType.marine) {
      research.add(
        'Uwaga: Wskazano gatunek morski przy zbiorniku słodkowodnym — zweryfikuj typ wody (słodka vs słona).',
      );
    }

    if (research.isEmpty) {
      research.add(
        'Przed zakupem zawsze sprawdź w rzetelnych źródłach akwarystycznych wymagania każdego gatunku dla Twojej konkretnej wody i filtracji.',
      );
    }

    final tankName = switch (tankType) {
      TankType.marine => 'Planowane Akwarium Morskie ${volume.round()}L',
      TankType.shrimp => 'Planowane Krewetkarium ${volume.round()}L',
      TankType.planted => 'Planowane Akwarium Roślinne ${volume.round()}L',
      TankType.biotope => 'Planowany Biotop ${volume.round()}L',
      _ => 'Planowane Akwarium ${volume.round()}L',
    };

    return SetupAssistantInterpretation(
      rawInputPl: userDescriptionPl,
      inferredNamePl: tankName,
      inferredVolumeLiters: volume,
      volumeWasGuessed: volumeGuessed,
      inferredTankType: tankType,
      inferredWaterSource: waterSource,
      matchedSpecies: matched,
      importantUnknownsPl: unknowns,
      checksWithReasons: checks,
      furtherResearchNotesPl: research,
      honestDisclaimerPl: disclaimerPl,
    );
  }

  static List<FishSpecies> _matchSpeciesFromText(
    String lower,
    List<FishSpecies> catalog,
  ) {
    final keywordMap = <String, String>{
      'neon': 'neon_innesa',
      'innesa': 'neon_innesa',
      'kirysek': 'kirysek_panda',
      'kirysk': 'kirysek_panda',
      'bojownik': 'bojownik_wspanialy',
      'betta': 'bojownik_wspanialy',
      'krewetk': 'krewetka_red_cherry',
      'red cherry': 'krewetka_red_cherry',
      'amano': 'krewetka_amano',
      'gupik': 'gupik_pawie_oczko',
      'razbor': 'razbora_klinowa',
      'skalar': 'skalar_zaglowiec',
      'zbrojnik': 'zbrojnik_niebieski',
      'glonojad': 'zbrojnik_niebieski',
      'otosek': 'otosek_przyujsciowy',
      'otosk': 'otosek_przyujsciowy',
      'ślimak': 'slimak_helmet',
      'slimak': 'slimak_helmet',
      'brzank': 'brzanka_sumatrzanska',
      'danio': 'danio_pregowane',
      'ramirez': 'pielęgniczka_ramireza',
      'błazen': 'blazenek_okoniowy',
      'blazen': 'blazenek_okoniowy',
    };

    final foundIds = <String>{};
    for (final entry in keywordMap.entries) {
      if (lower.contains(entry.key)) {
        foundIds.add(entry.value);
      }
    }
    for (final sp in catalog) {
      if (lower.contains(sp.polishName.toLowerCase())) {
        foundIds.add(sp.id);
      }
    }

    return catalog.where((s) => foundIds.contains(s.id)).toList();
  }
}
