import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/models.dart';
import '../../domain/setup_assistant_parser.dart';
import '../../domain/water_analyzer.dart';

/// Structured Story 3 (Sam) explanation returned by Gemini/OpenAI LLM or safe deterministic fallback.
class WaterExplanationResult {
  const WaterExplanationResult({
    required this.summaryPl,
    required this.dataBasisUsedPl,
    required this.staleOrMissingContextPl,
    required this.cautiousNextStepsPl,
    required this.uncertaintyDisclaimerPl,
    required this.providerUsed,
  });

  final String summaryPl;
  final List<String> dataBasisUsedPl;
  final List<String> staleOrMissingContextPl;
  final List<String> cautiousNextStepsPl;
  final String uncertaintyDisclaimerPl;
  final String providerUsed;

  factory WaterExplanationResult.fromJson(Map<String, dynamic> json) {
    return WaterExplanationResult(
      summaryPl: json['summaryPl'] as String? ?? '',
      dataBasisUsedPl: (json['dataBasisUsedPl'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      staleOrMissingContextPl:
          (json['staleOrMissingContextPl'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toList(),
      cautiousNextStepsPl:
          (json['cautiousNextStepsPl'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toList(),
      uncertaintyDisclaimerPl: json['uncertaintyDisclaimerPl'] as String? ??
          'Ta interpretacja to niepewne wsparcie decyzji, nie diagnoza weterynaryjna.',
      providerUsed: json['providerUsed'] as String? ?? 'Backend LLM',
    );
  }
}

/// Wrapper combining a Story 2 [SetupAssistantInterpretation] with the engine label that generated it.
class SetupAssistantLlmResult {
  const SetupAssistantLlmResult({
    required this.interpretation,
    required this.providerUsed,
  });

  final SetupAssistantInterpretation interpretation;
  final String providerUsed;
}

/// HTTP client calling Posejdon Backend's Grounded LLM endpoints (Gemini 2.5 Flash / OpenAI-compatible):
/// - `POST /api/v1/llm/setup-assistant` (Story 2 — Maya)
/// - `POST /api/v1/llm/explain-water` (Story 3 — Sam)
///
/// Falls back transparently to local deterministic engines when offline or backend is disabled.
class LlmAssistantClient {
  LlmAssistantClient({
    required this.config,
    http.Client? httpClient,
  }) : _client = httpClient ?? http.Client();

  final AppBackendConfig config;
  final http.Client _client;

  Map<String, String> _headers() => {
        'Content-Type': 'application/json',
        if (config.effectiveAuthToken.isNotEmpty)
          'Authorization': 'Bearer ${config.effectiveAuthToken}',
      };

  /// Story 2 (Maya): Calls backend LLM for everyday-language setup analysis,
  /// falling back seamlessly to [BeginnerSetupAssistant.interpret] when offline.
  Future<SetupAssistantLlmResult> interpretSetup({
    required String userDescriptionPl,
    required List<FishSpecies> catalog,
  }) async {
    if (config.useProductionBackend && config.backendBaseUrl.isNotEmpty) {
      try {
        final uri =
            Uri.parse('${config.backendBaseUrl}/api/v1/llm/setup-assistant');
        final response = await _client
            .post(
              uri,
              headers: _headers(),
              body: jsonEncode({
                'userDescriptionPl': userDescriptionPl,
                'availableSpecies': catalog
                    .map(
                      (s) => {
                        'id': s.id,
                        'polishName': s.polishName,
                        'waterType': s.waterType.name,
                        'minTankLiters': s.minTankLiters,
                      },
                    )
                    .toList(),
              }),
            )
            .timeout(const Duration(seconds: 20));

        if (response.statusCode == 200) {
          final json = jsonDecode(utf8.decode(response.bodyBytes))
              as Map<String, dynamic>;
          final speciesById = {for (final s in catalog) s.id: s};
          final matchedIds =
              (json['matchedSpeciesIds'] as List<dynamic>? ?? const [])
                  .map((e) => e.toString())
                  .toList();
          final matchedSpecies = matchedIds
              .map((id) => speciesById[id])
              .whereType<FishSpecies>()
              .toList();

          final tankType = TankType.values.firstWhere(
            (t) => t.name == json['inferredTankType'],
            orElse: () => TankType.freshwater,
          );
          final waterSource = WaterSource.values.firstWhere(
            (w) => w.name == json['inferredWaterSource'],
            orElse: () => WaterSource.tap,
          );
          final checks =
              (json['checksWithReasons'] as List<dynamic>? ?? const [])
                  .whereType<Map<String, dynamic>>()
                  .map(
                    (c) => SetupCheckReason(
                      titlePl: c['titlePl'] as String? ?? '',
                      whyItMattersPl: c['whyItMattersPl'] as String? ?? '',
                      isTankSpecific: c['isTankSpecific'] as bool? ?? false,
                    ),
                  )
                  .toList();

          return SetupAssistantLlmResult(
            interpretation: SetupAssistantInterpretation(
              rawInputPl: userDescriptionPl,
              inferredNamePl:
                  json['inferredNamePl'] as String? ?? 'Planowane akwarium',
              inferredVolumeLiters:
                  (json['inferredVolumeLiters'] as num?)?.toDouble() ?? 60.0,
              volumeWasGuessed: json['volumeWasGuessed'] as bool? ?? false,
              inferredTankType: tankType,
              inferredWaterSource: waterSource,
              matchedSpecies: matchedSpecies,
              importantUnknownsPl:
                  (json['importantUnknownsPl'] as List<dynamic>? ?? const [])
                      .map((e) => e.toString())
                      .toList(),
              checksWithReasons: checks,
              furtherResearchNotesPl:
                  (json['furtherResearchNotesPl'] as List<dynamic>? ?? const [])
                      .map((e) => e.toString())
                      .toList(),
              honestDisclaimerPl: json['honestDisclaimerPl'] as String? ??
                  BeginnerSetupAssistant.disclaimerPl,
            ),
            providerUsed: json['providerUsed'] as String? ?? 'Backend LLM',
          );
        }
      } catch (_) {
        // Fall through cleanly to local deterministic interpreter
      }
    }

    return SetupAssistantLlmResult(
      interpretation: BeginnerSetupAssistant.interpret(
        userDescriptionPl: userDescriptionPl,
        catalog: catalog,
      ),
      providerUsed: 'Lokalny parser regułowy (tryb offline)',
    );
  }

  /// Story 3 (Sam): Explains water readings in full tank context via backend Gemini LLM,
  /// with grounded deterministic fallback offline.
  Future<WaterExplanationResult> explainWaterReading({
    required Aquarium aquarium,
    required List<WaterReading> recentReadings,
    required List<String> speciesNamesPl,
    required WaterReadingContextReport contextReport,
    required List<String> recentContextLogsPl,
    String userQuestionPl = '',
  }) async {
    if (config.useProductionBackend && config.backendBaseUrl.isNotEmpty) {
      try {
        final uri =
            Uri.parse('${config.backendBaseUrl}/api/v1/llm/explain-water');
        final tail = recentReadings.length > 5
            ? recentReadings.sublist(recentReadings.length - 5)
            : recentReadings;

        final response = await _client
            .post(
              uri,
              headers: _headers(),
              body: jsonEncode({
                'aquariumId': aquarium.id,
                'tankName': aquarium.name,
                'tankType': aquarium.tankType.name,
                'volumeLiters': aquarium.volumeLiters,
                'speciesNamesPl': speciesNamesPl,
                'recentReadings': tail
                    .map(
                      (r) => {
                        'recordedAt': r.recordedAt.toUtc().toIso8601String(),
                        'source': r.source.name,
                        'tempC': r.tempC,
                        'ph': r.ph,
                        'nh3MgL': r.nh3MgL,
                        'no2MgL': r.no2MgL,
                        'no3MgL': r.no3MgL,
                        'ghDgh': r.ghDgh,
                        'khDkh': r.khDkh,
                        'tdsPpm': r.tdsPpm,
                        'salinityPpt': r.salinityPpt,
                      },
                    )
                    .toList(),
                'isStale': contextReport.isStale,
                'freshnessLabelPl': contextReport.freshnessLabelPl,
                'missingContextPl': contextReport.missingContextPl,
                'recentContextLogsPl': recentContextLogsPl.take(5).toList(),
                'userQuestionPl': userQuestionPl,
              }),
            )
            .timeout(const Duration(seconds: 20));

        if (response.statusCode == 200) {
          return WaterExplanationResult.fromJson(
            jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
          );
        }
      } catch (_) {
        // Fall through cleanly to local grounded explanation
      }
    }

    return _buildLocalWaterExplanation(
      aquarium: aquarium,
      recentReadings: recentReadings,
      speciesNamesPl: speciesNamesPl,
      contextReport: contextReport,
    );
  }

  WaterExplanationResult _buildLocalWaterExplanation({
    required Aquarium aquarium,
    required List<WaterReading> recentReadings,
    required List<String> speciesNamesPl,
    required WaterReadingContextReport contextReport,
  }) {
    if (recentReadings.isEmpty) {
      return WaterExplanationResult(
        summaryPl:
            'Brak zapisanych pomiarów dla „${aquarium.name}” — nie można jeszcze porównać odczytu z kontekstem zbiornika ani trendem.',
        dataBasisUsedPl: contextReport.dataBasisPl,
        staleOrMissingContextPl: contextReport.missingContextPl,
        cautiousNextStepsPl: [
          'Wykonaj podstawowe testy wody (Temp, pH, NH₃, NO₂⁻, NO₃⁻${aquarium.isMarine ? ", Zasolenie ppt" : ""}) i zapisz je z jednostkami oraz czasem.',
        ],
        uncertaintyDisclaimerPl: contextReport.cautionNotePl,
        providerUsed: 'Lokalna analiza regułowa (tryb offline)',
      );
    }

    final latest = recentReadings.last;
    final prev = recentReadings.length >= 2
        ? recentReadings[recentReadings.length - 2]
        : null;
    final concerns = <String>[];
    if (latest.nh3MgL > 0.02) {
      concerns.add('NH₃ ${latest.nh3MgL.toStringAsFixed(2)} mg/L (> 0.02)');
    }
    if (latest.no2MgL > 0.05) {
      concerns.add('NO₂⁻ ${latest.no2MgL.toStringAsFixed(2)} mg/L (> 0.05)');
    }
    if (latest.no3MgL > 30) {
      concerns.add('NO₃⁻ ${latest.no3MgL.toStringAsFixed(0)} mg/L (> 30)');
    }
    if (aquarium.isMarine &&
        (latest.salinityPpt < 33.0 || latest.salinityPpt > 35.5)) {
      concerns.add(
        'Zasolenie ${latest.salinityPpt.toStringAsFixed(1)} ppt (poza 33.0–35.5 ppt)',
      );
    }

    final trendPart = prev == null
        ? ''
        : (latest.no3MgL - prev.no3MgL).abs() >= 5
            ? ' Względem poprzedniego wpisu NO₃⁻ zmieniło się o ${(latest.no3MgL - prev.no3MgL).toStringAsFixed(0)} mg/L.'
            : ' Względem poprzedniego wpisu główne parametry są zbliżone.';

    final summary = concerns.isNotEmpty
        ? 'W najnowszym odczycie dla „${aquarium.name}” uwagę zwraca: ${concerns.join(", ")}.$trendPart Pojedynczy wynik nie przesądza o jednej przyczynie — najpierw zweryfikuj pomiar i porównaj z zachowaniem obsady.'
        : 'Najnowszy zapisany pomiar dla „${aquarium.name}” mieści się w typowych widełkach bezpieczeństwa dla obecnej obsady (${speciesNamesPl.isEmpty ? "brak listy gatunków" : speciesNamesPl.take(4).join(", ")}).$trendPart${contextReport.isStale ? " Uwaga: dane są nieaktualne i nie potwierdzają obecnego stanu wody." : ""}';

    return WaterExplanationResult(
      summaryPl: summary,
      dataBasisUsedPl: contextReport.dataBasisPl,
      staleOrMissingContextPl: [
        if (contextReport.isStale) contextReport.freshnessLabelPl,
        ...contextReport.missingContextPl,
      ],
      cautiousNextStepsPl: [
        'W razie wątpliwości powtórz test (sprawdź jednostki, kalibrację sondy i datę ważności odczynników).',
        'Porównaj odczyt z obserwacją ryb i ostatnimi działaniami (podmiana, karmienie, czyszczenie filtra).',
        if (aquarium.isMarine)
          'W zbiorniku morskim zweryfikuj zasolenie skalibrowanym refraktometrem oraz działanie automatycznej dolewki (ATO).',
      ],
      uncertaintyDisclaimerPl: contextReport.cautionNotePl,
      providerUsed: 'Lokalna analiza regułowa (włącz backend + Gemini LLM dla pełnych wyjaśnień AI)',
    );
  }
}
