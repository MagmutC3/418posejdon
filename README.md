# AquaSense AI

A smart aquarium management app with 24/7 AI video monitoring. It is built in Flutter for iOS and Android, and the whole UI is in Polish.

The Phase 1 prototype runs entirely on the phone, with no backend:
- drift (SQLite) storage with seeded demo data
- simulated sensor telemetry
- a deterministic simulated vision engine
- the phone camera and local video files as video sources
- local push notifications

In Phase 2, production adapters replace these through Riverpod dependency injection. The adapters are REST, WebSocket, RTSP and MQTT, described in [docs/PRODUCTION_ARCHITECTURE.md](docs/PRODUCTION_ARCHITECTURE.md).

## Running the app

Requirements: Flutter 3.50 or newer (Dart 3.14) and Xcode (for iOS) or the Android SDK.

```bash
flutter pub get
dart run build_runner build      # only after changing the drift schema
flutter run                      # pick a simulator or device
```

Quality checks:

```bash
flutter analyze
flutter test
```

On first launch the app seeds 3 demo aquariums:

| Aquarium | State |
|---|---|
| **Akwarium Roślinne 120L** | Healthy, score ≈ 90+ |
| **Biotop Amazonka 240L** | NO₃ 42 mg/l, fish flashing (ocieranie się), open AI advisor plan |
| **Zbiornik Szpitalny 30L** | Ich treatment in progress |

The iOS simulator has no camera. When the camera is unavailable or permission is denied, the "Wideo 24/7" tab falls back to the simulated aquarium view, and full AI analysis still runs on it.

## Demo mode

Open it from the flask icon in the top bar, or from **Akwaria → Tryb Demo i Symulacja**. Each scenario runs against the aquarium selected at the top of the screen and goes through the real pipeline: data → analysis → alert → push → AI plan. After a scenario runs, **Przejdź** opens the result.

| Scenario | What happens |
|---|---|
| Skok amoniaku (NH₃ 1.2 mg/l) | Critical reading, the health score drops, a push notification, and a plan with a water change in liters |
| Ospa rybia na wideo (89%) | A box on the video, a 24/7 event, a critical alert, and a treatment plan that warns about shrimp and snails |
| Nowe ryby na kamerze | Auto-ID of Razbora Klinowa (6 fish) and a "Dodaj do akwarium" banner that recalculates water thresholds and bioload |
| Przyducha | A behavior anomaly and aeration recommendations |
| Rozłączenie sensora temperatury | The sensor goes offline and an alert is raised; "Połącz ponownie" is under Woda i Sensory → Sensory |
| Resetuj dane demo | Restores the 3 demo aquariums |

## Structure

```
lib/
  core/        domain entities & enums, drift DB + seed, ports, adapters (prototype / remote stubs),
               services (alerts, analysis, settings), DI, router, theme, Polish strings
  features/    dashboard, video_monitoring, water_parameters, sensors, stocking, advisor,
               context_journal, aquariums, notifications, settings, demo_simulator
test/          domain engine unit tests + widget smoke tests
docs/          PRODUCTION_ARCHITECTURE.md
```

All UI copy lives in `lib/core/localization/app_strings_pl.dart` and `glossary_pl.dart`. Code, comments and documentation are in English.
