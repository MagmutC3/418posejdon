import 'package:aquasense_ai/core/database/app_database.dart';
import 'package:aquasense_ai/core/domain/models.dart';
import 'package:aquasense_ai/core/state/app_providers.dart';
import 'package:aquasense_ai/features/stocking/fish_names_sheet.dart';
import 'package:aquasense_ai/features/video_monitoring/fish_names.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';

TankInhabitant inh(String id, String species, int qty, [List<String> names = const []]) => TankInhabitant(
      id: id,
      aquariumId: 'aq',
      speciesId: species,
      quantity: qty,
      addedAt: DateTime(2026, 12, 1),
      discoverySource: DiscoverySource.manual,
      healthState: InhabitantHealthState.healthy,
      fishNames: names,
    );

VideoFrameDetection det(String track, String species) => VideoFrameDetection(
      trackId: track,
      normalizedRect: const NormalizedRect(left: 0.1, top: 0.1, width: 0.1, height: 0.1),
      speciesId: species,
      speciesNamePl: species,
      speciesConfidence: 0.9,
      behaviorTag: BehaviorTag.normalSwimming,
      behaviorConfidence: 0.9,
      diseaseFlag: DiseaseFlag.none,
      diseaseConfidence: 0,
    );

void main() {
  test('k-th detected fish of a species gets the k-th name; unnamed and extra fish get none', () {
    final stock = [
      inh('a', 'neon', 3, ['Iskra', '', 'Błysk']),
      inh('b', 'bojownik', 1, ['Neptun']),
    ];
    final frame = [det('ID-01', 'bojownik'), det('ID-02', 'neon'), det('ID-03', 'neon'), det('ID-04', 'neon'), det('ID-05', 'neon')];
    expect(fishNamesForFrame(frame, stock), {'ID-01': 'Neptun', 'ID-02': 'Iskra', 'ID-04': 'Błysk'});
    expect(stockSlotFor(frame[3], frame, stock), (stock[0], 2));
    expect(stockSlotFor(frame[4], frame, stock), isNull, reason: 'more fish seen than in stock');
  });

  test('names beyond the current quantity are ignored', () {
    expect(inh('a', 'neon', 1, ['A', 'B']).nameAt(1), isNull);
  });

  test('names persist through the database', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await db.upsertInhabitant(inh('x', 'neon', 2, ['Iskra', 'Błysk']));
    final back = (await db.getInhabitants('aq')).single;
    expect(back.fishNames, ['Iskra', 'Błysk']);
  });

  testWidgets('naming a fish from the tapped-fish sheet saves it to the stock entry', (tester) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final db = AppDatabase.inMemory();
    final bojownik = inh('b', 'bojownik', 1);
    await tester.runAsync(() => db.upsertInhabitant(bojownik));
    await tester.pumpWidget(ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: MaterialApp(home: Scaffold(body: FishNameField(inhabitant: bojownik, index: 0))),
    ));
    await tester.enterText(find.byKey(const Key('inline_fish_name')), 'Neptun');
    await tester.tap(find.byKey(const Key('inline_fish_name_save')));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();
    final saved = (await tester.runAsync(() => db.getInhabitants('aq')))!.single;
    expect(saved.nameAt(0), 'Neptun');
    expect(find.text('Zapisano'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(db.close);
  });
}
