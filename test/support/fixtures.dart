import 'package:aquasense_ai/core/database/seed/species_catalog.dart';
import 'package:aquasense_ai/core/domain/entities.dart';
import 'package:aquasense_ai/core/domain/enums.dart';
import 'package:aquasense_ai/features/stocking/domain/stocking_engine.dart';

final fixedNow = DateTime(2026, 12, 5, 12);

Aquarium tank({
  String id = 'aq_test',
  double volume = 120,
  TankType type = TankType.planted,
  String filter = 'Filtr kubełkowy',
  bool co2 = false,
  PlantDensity plants = PlantDensity.medium,
  String feeding = '1 raz dziennie',
}) =>
    Aquarium(
      id: id,
      name: 'Test',
      tankType: type,
      volumeLiters: volume,
      lengthCm: 80,
      widthCm: 35,
      heightCm: 45,
      setupDate: fixedNow.subtract(const Duration(days: 300)),
      cyclingStatus: CyclingStatus.mature,
      filterDescription: filter,
      heaterWattage: 100,
      co2Enabled: co2,
      lightingHoursPerDay: 8,
      substrateType: 'Piasek',
      plantDensity: plants,
      waterSource: WaterSource.tap,
      feedingSchedule: feeding,
      cameraSourceMode: CameraSourceMode.simulated,
      is24x7MonitoringEnabled: true,
      createdAt: fixedNow.subtract(const Duration(days: 300)),
    );

StockEntry entry(String speciesId, int qty) => StockEntry(kSpeciesById[speciesId]!, qty);

TankInhabitant inhabitant(String speciesId, int qty, {DateTime? addedAt, String aquariumId = 'aq_test'}) => TankInhabitant(
      id: 'inh_$speciesId',
      aquariumId: aquariumId,
      speciesId: speciesId,
      quantity: qty,
      addedAt: addedAt ?? fixedNow.subtract(const Duration(days: 100)),
      discoverySource: DiscoverySource.manual,
      healthState: HealthState.healthy,
    );

WaterReading reading({
  double temp = 24.2,
  double ph = 7.0,
  double nh3 = 0.0,
  double no2 = 0.0,
  double no3 = 12,
  double gh = 8,
  double kh = 4,
  double tds = 220,
  double o2 = 7.5,
  double co2 = 8,
  String aquariumId = 'aq_test',
}) =>
    WaterReading(
      id: 'r1',
      aquariumId: aquariumId,
      recordedAt: fixedNow,
      source: ReadingSource.sensor,
      tempC: temp,
      ph: ph,
      nh3MgL: nh3,
      no2MgL: no2,
      no3MgL: no3,
      ghDgh: gh,
      khDkh: kh,
      tdsPpm: tds,
      dissolvedO2MgL: o2,
      co2Ppm: co2,
    );

BehaviorSnapshot behavior({double surface = 2, int flashing = 0, double anomaly = 10, double activity = 60}) => BehaviorSnapshot(
      id: 'b1',
      aquariumId: 'aq_test',
      timestamp: fixedNow,
      activityIndex: activity,
      baselineActivityIndex: 60,
      surfaceTimePct: surface,
      hidingTimePct: 10,
      aggressionEventsCount: 0,
      flashingEventsCount: flashing,
      schoolingCohesion: 80,
      anomalyScore: anomaly,
    );
