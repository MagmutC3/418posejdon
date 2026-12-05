# AquaSense AI — Backend Produkcyjny (Etap 2: FastAPI + WebSocket + MQTT + Worker 24/7)

Serwer referencyjny Etapu 2 w pełni zgodny z kontraktami aplikacji mobilnej Flutter (`lib/core/adapters/remote_stubs/`).

## Funkcje
- **`POST /api/v1/vision/analyze`** — Analiza klatek wideo (base64) z detekcją gatunków, chorób i zachowania. Obsługuje lokalny silnik heurystyczny/YOLO-ready oraz opcjonalny adapter HTTP Vision LLM (`AQUASENSE_VISION_PROVIDER=vlm_http`).
- **`WS /ws/tanks/{tankId}/monitoring`** — Strumień WebSocket 24/7 wysyłający wykryte zdarzenia (`VideoEventLog`) w czasie rzeczywistym do aplikacji Flutter.
- **`POST /api/v1/tanks/{tankId}/monitoring/start|stop`** — Uruchamianie i zatrzymywanie bezobsługowego Workera 24/7 dla wybranego zbiornika (RTSP lub tryb symulacji).
- **`POST /api/v1/tanks/{tankId}/sensors/ingest` + mostek MQTT** — Odbiór odczytów z czujników ESP32 / ESPHome / Home Assistant (`aquasense/{tankId}/sensors/{sensorType}`), zapis w SQLite oraz natychmiastowe alerty (wyciek wody, przegrzanie, skok pH).
- **Trwała baza SQLite** + **Docker Compose** z brokerem Eclipse Mosquitto MQTT.

## Uruchomienie lokalne
```bash
cd backend
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```
Dokumentacja OpenAPI (Swagger): `http://localhost:8000/docs`.

## Uruchomienie z Dockerem (API + MQTT Mosquitto)
```bash
cd backend
docker compose up --build
```

## Podłączenie aplikacji Flutter
1. W aplikacji otwórz **Akwaria → Połączenie z backendem (Etap 2)**.
2. Przełącz tryb na **Backend produkcyjny (Beta)**.
3. Wpisz adres serwera (np. `http://10.0.2.2:8000` dla emulatora Android lub `http://<IP_KOMPUTERA>:8000` dla fizycznego telefonu) i kliknij **Testuj połączenie**.

## Testy automatyczne backendu
```bash
cd backend
.venv/bin/pytest -v
```
