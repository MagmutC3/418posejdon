import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/adapters/remote_stubs/llm_assistant_client.dart';
import '../../core/domain/models.dart';
import '../../core/domain/setup_assistant_parser.dart';
import '../../core/localization/app_strings.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/common_widgets.dart';

const _uuid = Uuid();

/// Story 2 (Maya): Everyday-language Beginner Setup Assistant.
/// Lets first-time owners describe their planned tank in natural Polish, review & correct
/// what the assistant understood, see important unknowns, general vs tank-specific checks,
/// why each check matters, compatibility research prompts, and an honest non-guarantee notice.
/// Supports Gemini 2.5 Flash / OpenAI-compatible LLM via backend with instant local fallback.
class BeginnerSetupAssistantScreen extends ConsumerStatefulWidget {
  const BeginnerSetupAssistantScreen({super.key});

  @override
  ConsumerState<BeginnerSetupAssistantScreen> createState() =>
      _BeginnerSetupAssistantScreenState();
}

class _BeginnerSetupAssistantScreenState
    extends ConsumerState<BeginnerSetupAssistantScreen> {
  final _inputCtrl = TextEditingController(
    text: 'Planuję pierwsze akwarium 60 litrów na wodzie z kranu, chcę neony i krewetki red cherry.',
  );

  double? _overrideVolume;
  TankType? _overrideType;
  WaterSource? _overrideWaterSource;
  List<FishSpecies>? _overrideSpecies;

  bool _isAnalyzingLlm = false;
  SetupAssistantLlmResult? _llmResult;

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  void _resetOverrides() {
    setState(() {
      _overrideVolume = null;
      _overrideType = null;
      _overrideWaterSource = null;
      _overrideSpecies = null;
      _llmResult = null;
    });
  }

  Future<void> _analyzeWithLlm(List<FishSpecies> catalog) async {
    final text = _inputCtrl.text.trim();
    if (text.length < 3) return;
    setState(() => _isAnalyzingLlm = true);
    try {
      final result = await ref.read(llmAssistantClientProvider).interpretSetup(
            userDescriptionPl: text,
            catalog: catalog,
          );
      if (!mounted) return;
      setState(() {
        _llmResult = result;
        _overrideVolume = null;
        _overrideType = null;
        _overrideWaterSource = null;
        _overrideSpecies = null;
      });
    } finally {
      if (mounted) setState(() => _isAnalyzingLlm = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(speciesCatalogProvider).asData?.value ?? const [];
    final hasUserOverrides = _overrideVolume != null ||
        _overrideType != null ||
        _overrideWaterSource != null ||
        _overrideSpecies != null;
    final baseInterpretation =
        (!hasUserOverrides && _llmResult != null)
            ? _llmResult!.interpretation
            : BeginnerSetupAssistant.interpret(
                userDescriptionPl: _inputCtrl.text,
                catalog: catalog,
                overrideVolumeLiters:
                    _overrideVolume ?? _llmResult?.interpretation.inferredVolumeLiters,
                overrideTankType:
                    _overrideType ?? _llmResult?.interpretation.inferredTankType,
                overrideWaterSource: _overrideWaterSource ??
                    _llmResult?.interpretation.inferredWaterSource,
                overrideSpecies:
                    _overrideSpecies ?? _llmResult?.interpretation.matchedSpecies,
              );
    final interpretation = baseInterpretation;
    final providerBadgeLabel = _llmResult?.providerUsed ??
        'Podgląd na żywo (lokalny parser)';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Asystent startowy akwarium'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Everyday language input card
          GlassCard(
            borderColor: AppColors.primaryTeal.withValues(alpha: 0.55),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Opisz planowane akwarium własnymi słowami',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  'Napisz potocznie, jaki litraż, rodzaj wody lub ryby planujesz — asystent pokaże, co zrozumiał i co warto sprawdzić przed wpuszczeniem zwierząt.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _inputCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText:
                        'Np. Mam szafkę pod zbiornik 80 litrów, chcę rośliny, bojownika i kiryski...',
                  ),
                  onChanged: (_) => _resetOverrides(),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ActionChip(
                      label: const Text('60L neony + krewetki'),
                      onPressed: () {
                        _inputCtrl.text =
                            'Planuję pierwsze akwarium 60 litrów na wodzie z kranu, chcę neony i krewetki red cherry.';
                        _resetOverrides();
                      },
                    ),
                    ActionChip(
                      label: const Text('30L bojownik'),
                      onPressed: () {
                        _inputCtrl.text =
                            'Chcę małe akwarium roślinne 30 litrów dla bojownika na wodzie kranowej.';
                        _resetOverrides();
                      },
                    ),
                    ActionChip(
                      label: const Text('100L morskie błazenki'),
                      onPressed: () {
                        _inputCtrl.text =
                            'Marzę o akwarium morskim 100 litrów z błazenkami na wodzie RO.';
                        _resetOverrides();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed:
                          _isAnalyzingLlm ? null : () => _analyzeWithLlm(catalog),
                      icon: _isAnalyzingLlm
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.auto_awesome_rounded, size: 16),
                      label: Text(
                        _isAnalyzingLlm
                            ? 'Analizuję (LLM)...'
                            : 'Analizuj z AI (Gemini LLM)',
                      ),
                    ),
                    StatusBadge(
                      label: providerBadgeLabel,
                      color: AppColors.secondaryCyan,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2. Review & Correct what the assistant understood
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.fact_check_outlined,
                        size: 18, color: AppColors.secondaryCyan),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Co zrozumiał asystent (sprawdź i popraw)',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Litraż: ${interpretation.inferredVolumeLiters.round()} L'
                        '${interpretation.volumeWasGuessed ? " (wstępne założenie)" : ""}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: interpretation.inferredVolumeLiters.clamp(15, 400),
                  min: 15,
                  max: 400,
                  divisions: 77,
                  label: '${interpretation.inferredVolumeLiters.round()} L',
                  onChanged: (v) => setState(
                    () => _overrideVolume = (v / 5).round() * 5.0,
                  ),
                ),
                DropdownButtonFormField<TankType>(
                  initialValue: interpretation.inferredTankType,
                  decoration: const InputDecoration(
                    labelText: 'Rozpoznany typ zbiornika',
                  ),
                  items: TankType.values
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(AppStrings.tankTypeLabel(t)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _overrideType = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<WaterSource>(
                  initialValue: interpretation.inferredWaterSource,
                  decoration: const InputDecoration(
                    labelText: 'Rozpoznane źródło wody',
                  ),
                  items: WaterSource.values
                      .map(
                        (w) => DropdownMenuItem(
                          value: w,
                          child: Text(AppStrings.waterSourceLabel(w)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _overrideWaterSource = v);
                  },
                ),
                const SizedBox(height: 10),
                Text(
                  'Rozpoznane planowane gatunki (${interpretation.matchedSpecies.length}):',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ...interpretation.matchedSpecies.map(
                      (sp) => InputChip(
                        label: Text(sp.polishName),
                        onDeleted: () {
                          final next = List<FishSpecies>.from(
                            interpretation.matchedSpecies,
                          )..removeWhere((s) => s.id == sp.id);
                          setState(() => _overrideSpecies = next);
                        },
                      ),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.add_rounded, size: 16),
                      label: const Text('Dodaj gatunek'),
                      onPressed: () => _pickSpeciesToAdd(
                        context,
                        catalog,
                        interpretation.matchedSpecies,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 3. Important Unknowns
          GlassCard(
            borderColor: AppColors.warning.withValues(alpha: 0.65),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.help_outline_rounded,
                        size: 18, color: AppColors.warning),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Ważne niewiadome przed startem',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ...interpretation.importantUnknownsPl.map(
                  (u) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Text('• $u', style: const TextStyle(fontSize: 12.5)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 4. General vs Tank-Specific Checks + WHY each matters
          const SectionHeader(
            title: 'Kluczowe sprawdzenia (ogólne vs dla Twojego zbiornika)',
          ),
          const SizedBox(height: 8),
          ...interpretation.checksWithReasons.map(
            (check) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StatusBadge(
                      label: check.isTankSpecific
                          ? 'Zależne od Twojego zbiornika'
                          : 'Wiedza ogólna',
                      color: check.isTankSpecific
                          ? AppColors.primaryTeal
                          : AppColors.secondaryCyan,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      check.titlePl,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Dlaczego to ważne: ${check.whyItMattersPl}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // 5. Compatibility & Further Research Prompts
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Co wymaga głębszego sprawdzenia (obsada i zgodność)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                ...interpretation.furtherResearchNotesPl.map(
                  (note) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child:
                        Text('• $note', style: const TextStyle(fontSize: 12.5)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 6. Explicit Non-Guarantee Disclaimer
          GlassCard(
            borderColor: AppColors.secondaryCyan.withValues(alpha: 0.55),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline_rounded,
                    size: 18, color: AppColors.secondaryCyan),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    interpretation.honestDisclaimerPl,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 7. Create tank from reviewed understanding
          FilledButton.icon(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () async {
              final now = DateTime.now();
              final tank = Aquarium(
                id: 'tank_${_uuid.v4()}',
                name: interpretation.inferredNamePl,
                tankType: interpretation.inferredTankType,
                volumeLiters: interpretation.inferredVolumeLiters,
                lengthCm: 60,
                widthCm: 30,
                heightCm: 35,
                setupDate: now,
                cyclingStatus: CyclingStatus.cycling,
                filterDescription: 'Do uzupełnienia (wybierz filtr biologiczny)',
                heaterWattage:
                    (interpretation.inferredVolumeLiters * 1.0).round().clamp(25, 300),
                co2Enabled:
                    interpretation.inferredTankType == TankType.planted,
                lightingHoursPerDay: 7.0,
                substrateType: 'Do uzupełnienia',
                plantDensity:
                    interpretation.inferredTankType == TankType.planted
                        ? PlantDensity.medium
                        : PlantDensity.low,
                waterSource: interpretation.inferredWaterSource,
                feedingSchedule: 'Zbiornik w trakcie dojrzewania (bez karmienia)',
                cameraSourceMode: CameraSourceMode.simulated,
                is24x7MonitoringEnabled: false, // Honestly unmonitored until camera linked!
                createdAt: now,
              );
              await ref
                  .read(appActionsProvider)
                  .createAquariumWithInitialTodos(tank);
              if (!context.mounted) return;
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Utworzono "${tank.name}" w trybie dojrzewania (cykl azotowy).',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: const Text('Utwórz planowany zbiornik z tych ustaleń'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickSpeciesToAdd(
    BuildContext context,
    List<FishSpecies> catalog,
    List<FishSpecies> current,
  ) async {
    final chosen = await showDialog<FishSpecies>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Wybierz planowany gatunek'),
        children: catalog
            .where((s) => !current.any((c) => c.id == s.id))
            .map(
              (s) => SimpleDialogOption(
                onPressed: () => Navigator.of(ctx).pop(s),
                child: Text('${s.polishName} (${s.minTankLiters.round()}L+)'),
              ),
            )
            .toList(),
      ),
    );
    if (chosen != null) {
      setState(() => _overrideSpecies = [...current, chosen]);
    }
  }
}
