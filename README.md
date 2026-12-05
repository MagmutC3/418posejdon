# AquaSense AI — Inteligentne Akwarium & Monitoring Wideo AI 24/7

Cross-platform **Flutter (Dart)** mobile application (iOS & Android) with a **100% Polish UI**, architected with **Clean Architecture (Port/Adapter)** and **offline-first Drift SQLite persistence**.

Runs immediately out-of-the-box in **Phase 1 Prototype Mode** (simulated telemetry + local phone camera / local video / animated underwater AI fallback) and is cleanly wired for **Phase 2 Production** (FastAPI + RTSP 24/7 Worker + YOLO/ByteTrack/VLM + MQTT/ESP32 IoT).

---

## Key Features (All 12 Modules Implemented)

1. **Wideo wykrywanie chorób** — Real-time bounding-box overlays for 7 fish diseases (*Ospa rybia (Ich)*, *Martwica płetw*, *Pleśniawka*, *Puchlina wodna*, *Choroba aksamitna*, *Zmętnienie oczu*, *Sklejone płetwy*), tappable clinical detail cards, recovery status tracking (*Aktywna → W trakcie leczenia → Wyleczona*), and 1-tap Advisor treatment plan generation.
2. **Automatyczne rozpoznawanie gatunku ryby na wideo** — Rolling species ID with confidence %, Auto-Discovery banner (*„Wykryto nowy gatunek na wideo — Dodać do obsady?”*), and manual snapshot scan.
3. **Analiza behawioralna ryby** — 24h activity vs 7-day rolling baseline chart (`fl_chart`), surface gasping (*przyducha*), flashing (*ocieranie się*), hiding, aggression, and schooling cohesion indicators.
4. **Analiza parametrów wody** — Dynamic species-aware safe thresholds computed as the intersection of all current inhabitants' needs (with conflict warnings), `24h` / `7 dni` / `30 dni` charts with safe-zone bands, manual droplet test logging, and Test Strip Photo Scan prototype.
5. **Doradca AI (Korelacja wielosygnałowa)** — Correlates water chemistry, video disease detections, behavioral anomalies, and user context logs; calculates exact water-change liters for the tank volume and warns about copper/malachite toxicity when shrimp, snails, or scaleless fish are present.
6. **Pulpit (Dashboard)** — Tank Health Score arc gauge (0–100 with 4 sub-scores), live 24/7 video preview tile, priority alert card, KPI water grid, behavioral summary, and 1-tap quick actions.
7. **Sugerowana obsada akwarium** — Pre-seeded catalog of 27 realistic species (freshwater, invertebrates, marine), bioload % gauge, swimming zone balance (*Góra / Środek / Dół*), schooling/predation/fin-nipping conflict checks, tailored suggestions, and a **Symulator przed zakupem** (What-If Planner).
8. **Obsługa wielu akwariów** — Unlimited tank CRUD, top-bar switcher pill, All-Tanks Overview triage screen, and guided Tank Creation Wizard that auto-calculates liters and generates a tailored Sensor To-Do checklist.
9. **Sensory i To-Do lista sensorów** — Live sensor cards with calibration flow + categorized hardware/maintenance checklist with PLN cost estimates and DIY ESP32/Home Assistant tips.
10. **Zbieranie kontekstu od użytkownika** — Tank profile context, 1-tap event journal (*Podmiana wody*, *Nowa obsada*, *Podanie leku*, *Czyszczenie filtra*, *Przerwa w prądzie*), and proactive contextual Q&A cards that dynamically refine Advisor plans.
11. **Powiadomienia** — Local push notifications (`flutter_local_notifications`) with Critical/Warning/Info Android channels, Quiet Hours (*Cisza nocna*) with critical bypass, snooze (2h / 24h), acknowledge, and deep-linking.
12. **Analiza wideo 24/7** — Switchable sources (`Symulacja AI`, `Kamera telefonu`, `Własny plik wideo`, `RTSP Etap 2`), HUD toggles, sampling interval controls (`1s`/`2s`/`5s`/`10s`), graceful simulated fallback when no camera is present, and 24h event timeline.

---

## Getting Started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Static Analysis & Tests
```bash
flutter analyze
flutter test
```

### Interactive Evaluation (*Tryb Demo i Symulacja*)
Tap the flask icon (`🧪`) in the app's top bar to trigger any of the 6 end-to-end scenarios on the active aquarium:
- Skok amoniaku (`NH₃ → 1.2 mg/L`)
- Wykrycie ospy rybiej na wideo (`89%`)
- Nowe ryby na kamerze (`Auto-ID: Razbora Klinowa 6 szt.`)
- Przyducha (pływanie przy tafli)
- Rozłączenie sensora temperatury
- Reset danych demo (przywraca 3 startowe zbiorniki)

---

## Phase 2 Production Blueprint
See [`docs/PRODUCTION_ARCHITECTURE.md`](docs/PRODUCTION_ARCHITECTURE.md) for REST, WebSocket 24/7, MQTT ESP32 schemas, and the RTSP Edge/Backend AI pipeline.
