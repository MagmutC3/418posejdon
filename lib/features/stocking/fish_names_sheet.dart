import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/domain/models.dart';
import '../../core/state/app_providers.dart';
import '../../core/theme/app_theme.dart';

/// Most name fields shown at once (large schools rarely get individual names).
const _maxNamedFish = 30;

/// Lets the owner name individual fish of one stock entry.
/// [focusIndex] opens the sheet with that fish's field focused.
Future<void> showFishNamesSheet(
  BuildContext context, {
  required TankInhabitant inhabitant,
  required String speciesNamePl,
  int? focusIndex,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _FishNamesSheet(inhabitant: inhabitant, speciesNamePl: speciesNamePl, focusIndex: focusIndex),
    );

class _FishNamesSheet extends ConsumerStatefulWidget {
  const _FishNamesSheet({required this.inhabitant, required this.speciesNamePl, this.focusIndex});
  final TankInhabitant inhabitant;
  final String speciesNamePl;
  final int? focusIndex;

  @override
  ConsumerState<_FishNamesSheet> createState() => _FishNamesSheetState();
}

class _FishNamesSheetState extends ConsumerState<_FishNamesSheet> {
  late final List<TextEditingController> _controllers;
  bool _saving = false;

  int get _count => widget.inhabitant.quantity.clamp(0, _maxNamedFish);

  @override
  void initState() {
    super.initState();
    _controllers = [
      for (var i = 0; i < _count; i++) TextEditingController(text: widget.inhabitant.nameAt(i) ?? ''),
    ];
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    // Keep names of fish beyond the visible fields untouched.
    final names = [
      for (final c in _controllers) c.text,
      for (var i = _count; i < widget.inhabitant.fishNames.length; i++) widget.inhabitant.fishNames[i],
    ];
    await ref.read(appActionsProvider).setFishNames(widget.inhabitant, names);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Imiona: ${widget.speciesNamePl}', style: text.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Nadaj imiona swoim rybkom – pojawią się na podglądzie wideo. Kamera nie rozpoznaje '
            'osobników, więc przy jednakowo wyglądających rybach imię może trafić do innej z nich.',
            style: text.bodySmall?.copyWith(color: AppColors.darkTextSecondary),
          ),
          if (widget.inhabitant.quantity > _maxNamedFish)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('Pokazano pierwsze $_maxNamedFish z ${widget.inhabitant.quantity} osobników.', style: text.bodySmall),
            ),
          const SizedBox(height: 12),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: _count,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, i) => TextField(
                key: Key('fish_name_$i'),
                controller: _controllers[i],
                autofocus: widget.focusIndex == i,
                textCapitalization: TextCapitalization.words,
                maxLength: 24,
                textInputAction: i == _count - 1 ? TextInputAction.done : TextInputAction.next,
                onSubmitted: i == _count - 1 ? (_) => _save() : null,
                decoration: InputDecoration(
                  isDense: true,
                  counterText: '',
                  prefixIcon: const Icon(Icons.set_meal_outlined, size: 18),
                  labelText: _count == 1 ? 'Imię' : 'Rybka ${i + 1}',
                  hintText: 'np. Nemo',
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            key: const Key('fish_names_save'),
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.save_outlined),
            label: const Text('Zapisz imiona'),
          ),
        ],
      ),
    );
  }
}

/// Inline field to name one fish (the [index]-th of [inhabitant]) where it is
/// shown, e.g. in the sheet opened by tapping a fish on the video.
class FishNameField extends ConsumerStatefulWidget {
  const FishNameField({super.key, required this.inhabitant, required this.index});
  final TankInhabitant inhabitant;
  final int index;

  @override
  ConsumerState<FishNameField> createState() => _FishNameFieldState();
}

class _FishNameFieldState extends ConsumerState<FishNameField> {
  late final _controller = TextEditingController(text: widget.inhabitant.nameAt(widget.index) ?? '');
  bool _saved = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final names = [...widget.inhabitant.fishNames];
    while (names.length <= widget.index) {
      names.add('');
    }
    names[widget.index] = _controller.text;
    await ref.read(appActionsProvider).setFishNames(widget.inhabitant, names);
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    setState(() => _saved = true);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            key: const Key('inline_fish_name'),
            controller: _controller,
            textCapitalization: TextCapitalization.words,
            maxLength: 24,
            textInputAction: TextInputAction.done,
            onChanged: (_) {
              if (_saved) setState(() => _saved = false);
            },
            onSubmitted: (_) => _save(),
            decoration: const InputDecoration(
              isDense: true,
              counterText: '',
              prefixIcon: Icon(Icons.badge_outlined, size: 18),
              labelText: 'Imię rybki',
              hintText: 'np. Nemo',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(width: 8),
        FilledButton(
          key: const Key('inline_fish_name_save'),
          onPressed: _saved ? null : _save,
          child: Text(_saved ? 'Zapisano' : 'Zapisz'),
        ),
      ],
    );
  }
}
