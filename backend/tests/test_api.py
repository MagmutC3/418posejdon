from __future__ import annotations

import base64
import json
from datetime import datetime, timezone

from fastapi.testclient import TestClient

from app.config import Settings
from app.main import create_app


def _make_client(api_key: str = "") -> TestClient:
    app = create_app(
        Settings(
            database_path=":memory:",
            api_key=api_key,
            mqtt_enabled=False,
            gemini_api_key="",
            vision_provider="heuristic",
        )
    )
    return TestClient(app)


def test_health_endpoint():
    with _make_client() as client:
        resp = client.get("/health")
        assert resp.status_code == 200
        body = resp.json()
        assert body["status"] == "ok"
        assert body["visionProvider"] == "heuristic"
        assert body["activeWorkers"] == 0


def test_bearer_api_key_auth():
    with _make_client(api_key="secret-token") as client:
        payload = {
            "aquariumId": "tank_planted_120",
            "capturedAt": datetime.now(timezone.utc).isoformat(),
            "imageBase64": base64.b64encode(b"frame-bytes").decode("ascii"),
            "knownSpeciesIds": ["neon_innesa"],
        }
        unauthorized = client.post("/api/v1/vision/analyze", json=payload)
        assert unauthorized.status_code == 401

        authorized = client.post(
            "/api/v1/vision/analyze",
            json=payload,
            headers={"Authorization": "Bearer secret-token"},
        )
        assert authorized.status_code == 200


def test_vision_analyze_normal_ich_and_auto_id():
    with _make_client() as client:
        now = datetime.now(timezone.utc).isoformat()
        img = base64.b64encode(b"aquarium-sample-frame").decode("ascii")

        # 1. Normal frame
        res = client.post(
            "/api/v1/vision/analyze",
            json={
                "aquariumId": "tank_planted_120",
                "capturedAt": now,
                "imageBase64": img,
                "knownSpeciesIds": ["neon_innesa", "kirysek_panda"],
            },
        )
        assert res.status_code == 200
        data = res.json()
        assert len(data["detections"]) == 2
        assert data["detections"][0]["speciesNamePl"] == "Neon Innesa"
        assert data["detections"][0]["diseaseFlag"] == "none"

        # 2. Ich disease scenario -> persists critical VideoEventLog
        ich_res = client.post(
            "/api/v1/vision/analyze",
            json={
                "aquariumId": "tank_planted_120",
                "capturedAt": now,
                "imageBase64": img,
                "knownSpeciesIds": ["neon_innesa"],
                "simulateScenario": "ich",
            },
        )
        assert ich_res.status_code == 200
        assert ich_res.json()["detections"][0]["diseaseFlag"] == "ich"

        events = client.get("/api/v1/tanks/tank_planted_120/events").json()
        assert any(e["eventType"] == "diseaseSuspected" and e["severity"] == "critical" for e in events)

        # 3. Auto-ID new species discovery
        auto_res = client.post(
            "/api/v1/vision/analyze",
            json={
                "aquariumId": "tank_planted_120",
                "capturedAt": now,
                "imageBase64": img,
                "knownSpeciesIds": ["neon_innesa"],
                "simulateScenario": "auto_id",
            },
        )
        assert auto_res.status_code == 200
        auto_body = auto_res.json()
        assert auto_body["autoDiscoveredSpeciesId"] == "razbora_klinowa"
        assert auto_body["autoDiscoveredCount"] == 6


def test_sensor_ingest_leak_alert_and_water_sync():
    with _make_client() as client:
        now = datetime.now(timezone.utc).isoformat()

        # Ingest temperature sensor
        temp_res = client.post(
            "/api/v1/tanks/tank_planted_120/sensors/ingest",
            json={
                "tankId": "tank_planted_120",
                "sensorType": "temperature",
                "value": 24.3,
                "unit": "°C",
                "recordedAt": now,
                "batteryPct": 95,
            },
        )
        assert temp_res.status_code == 200
        assert temp_res.json()["mqttTopic"] == "aquasense/tank_planted_120/sensors/temperature"

        # Ingest leak alarm -> creates critical event
        leak_res = client.post(
            "/api/v1/tanks/tank_planted_120/sensors/ingest",
            json={
                "tankId": "tank_planted_120",
                "sensorType": "leakDetector",
                "value": 1.0,
                "unit": "wyciek",
                "recordedAt": now,
            },
        )
        assert leak_res.status_code == 200

        sensors = client.get("/api/v1/tanks/tank_planted_120/sensors").json()
        assert len(sensors) == 2

        events = client.get("/api/v1/tanks/tank_planted_120/events").json()
        assert any("WYCIEKU" in e["titlePl"] and e["severity"] == "critical" for e in events)

        # Sync water reading
        w_res = client.post(
            "/api/v1/tanks/tank_planted_120/water",
            json={
                "aquariumId": "tank_planted_120",
                "recordedAt": now,
                "source": "sensor",
                "tempC": 24.3,
                "ph": 6.8,
                "nh3MgL": 0.0,
                "no2MgL": 0.0,
                "no3MgL": 14.0,
            },
        )
        assert w_res.status_code == 200
        latest = client.get("/api/v1/tanks/tank_planted_120/water/latest").json()
        assert latest["tempC"] == 24.3
        assert latest["no3MgL"] == 14.0


def test_rtsp_worker_lifecycle_and_websocket_24x7_stream():
    with _make_client() as client:
        with client.websocket_connect("/ws/tanks/tank_amazon_240/monitoring") as ws:
            # Verify ping/pong keepalive
            ws.send_text("ping")
            assert ws.receive_text() == "pong"

            # Start 24/7 worker -> emits immediate first heartbeat frame over WebSocket
            start_res = client.post(
                "/api/v1/tanks/tank_amazon_240/monitoring/start",
                json={
                    "rtspUrl": "rtsp://192.168.1.42:554/stream1",
                    "intervalSeconds": 5,
                    "knownSpeciesIds": ["skalar_zaglowiec", "zwinnik_jarzeniec"],
                },
            )
            assert start_res.status_code == 200
            assert start_res.json()["isRunning"] is True
            assert start_res.json()["mode"] == "rtsp_live"

            pushed = ws.receive_json()
            assert pushed["aquariumId"] == "tank_amazon_240"
            assert pushed["eventType"] == "monitoringHeartbeat"
            assert len(pushed["detections"]) == 2

            # Stop worker cleanly
            stop_res = client.post("/api/v1/tanks/tank_amazon_240/monitoring/stop")
            assert stop_res.status_code == 200
            assert stop_res.json()["isRunning"] is False


def test_jwe_register_login_refresh_me_and_auth_enforcement():
    app = create_app(
        Settings(
            database_path=":memory:",
            auth_required=True,
            jwe_secret_key="test-super-secret-jwe-key-256bit",
            mqtt_enabled=False,
        )
    )
    with TestClient(app) as client:
        # Protected route rejects missing JWE token when auth_required=True
        unauth = client.get("/api/v1/tanks/tank_planted_120/events")
        assert unauth.status_code == 401

        # 1. Register new user -> receives 5-part RFC 7516 JWE access & refresh tokens
        reg = client.post(
            "/api/v1/auth/register",
            json={
                "email": "akwarysta@example.com",
                "password": "StrongPassword123!",
                "displayName": "Jan Kowalski",
            },
        )
        assert reg.status_code == 201
        body = reg.json()
        assert body["tokenFormat"] == "JWE"
        assert body["algorithm"] == "A256KW+A256GCM"
        access_jwe = body["accessToken"]
        refresh_jwe = body["refreshToken"]
        assert len(access_jwe.split(".")) == 5
        assert len(refresh_jwe.split(".")) == 5

        # 2. Access protected route & /auth/me with JWE Bearer token
        me = client.get(
            "/api/v1/auth/me",
            headers={"Authorization": f"Bearer {access_jwe}"},
        )
        assert me.status_code == 200
        assert me.json()["email"] == "akwarysta@example.com"
        assert me.json()["displayName"] == "Jan Kowalski"

        # 3. Refresh token MUST NOT be accepted as an access token
        wrong_type = client.get(
            "/api/v1/auth/me",
            headers={"Authorization": f"Bearer {refresh_jwe}"},
        )
        assert wrong_type.status_code == 401

        # 4. Tampered JWE token MUST be rejected
        tampered = access_jwe[:-4] + "AAAA"
        bad = client.get(
            "/api/v1/auth/me",
            headers={"Authorization": f"Bearer {tampered}"},
        )
        assert bad.status_code == 401

        # 5. Refresh endpoint issues new valid JWE pair
        refreshed = client.post(
            "/api/v1/auth/refresh",
            json={"refreshToken": refresh_jwe},
        )
        assert refreshed.status_code == 200
        new_access = refreshed.json()["accessToken"]
        assert len(new_access.split(".")) == 5

        # 6. Login with password works & WebSocket accepts JWE token query param
        login = client.post(
            "/api/v1/auth/login",
            json={
                "email": "akwarysta@example.com",
                "password": "StrongPassword123!",
            },
        )
        assert login.status_code == 200
        with client.websocket_connect(
            f"/ws/tanks/tank_planted_120/monitoring?token={new_access}"
        ) as ws:
            ws.send_text("ping")
            assert ws.receive_text() == "pong"


def test_google_fcm_v1_device_registration_and_real_http_v1_request_format():
    import json
    import httpx
    from cryptography.hazmat.primitives import serialization
    from cryptography.hazmat.primitives.asymmetric import rsa
    from app.services.fcm_service import GoogleFcmService

    # Generate ephemeral RSA key for testing RS256 Google OAuth2 Service Account signing
    private_key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
    pem = private_key.private_bytes(
        encoding=serialization.Encoding.PEM,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption(),
    ).decode("utf-8")

    fake_sa = {
        "project_id": "aquasense-prod-123",
        "client_email": "fcm-sender@aquasense-prod-123.iam.gserviceaccount.com",
        "private_key": pem,
    }

    captured_requests: list[httpx.Request] = []

    def mock_handler(request: httpx.Request) -> httpx.Response:
        captured_requests.append(request)
        if str(request.url) == "https://oauth2.googleapis.com/token":
            return httpx.Response(
                200,
                json={"access_token": "ya29.mock-google-oauth-token", "expires_in": 3600},
            )
        if "/v1/projects/aquasense-prod-123/messages:send" in str(request.url):
            return httpx.Response(
                200,
                json={"name": "projects/aquasense-prod-123/messages/msg_001"},
            )
        return httpx.Response(404)

    cfg = Settings(
        database_path=":memory:",
        fcm_service_account_json=json.dumps(fake_sa),
        mqtt_enabled=False,
    )
    mock_client = httpx.AsyncClient(transport=httpx.MockTransport(mock_handler))
    fcm = GoogleFcmService(cfg, http_client=mock_client)
    app = create_app(cfg, custom_fcm_service=fcm)

    with TestClient(app) as client:
        # Register an iOS device FCM token
        reg = client.post(
            "/api/v1/devices/register",
            json={
                "token": "fcm_ios_device_token_abcdef123456",
                "platform": "ios",
                "aquariumIds": ["tank_planted_120"],
            },
        )
        assert reg.status_code == 200
        assert reg.json()["platform"] == "ios"

        # Dispatch test Google FCM v1 push notification
        push = client.post(
            "/api/v1/devices/test-push",
            json={
                "aquariumId": "tank_planted_120",
                "titlePl": "Alarm NH3!",
                "bodyPl": "Wykryto skok amoniaku 1.2 mg/L",
                "severity": "critical",
                "deepLinkRoute": "/advisor",
            },
        )
        assert push.status_code == 200
        report = push.json()
        assert report["configured"] is True
        assert report["dryRun"] is False
        assert report["sent"] == 1
        assert report["failed"] == 0
        assert report["endpoint"] == "https://fcm.googleapis.com/v1/projects/aquasense-prod-123/messages:send"

        # Verify actual Google OAuth2 + FCM HTTP v1 wire requests
        assert len(captured_requests) == 2
        oauth_req, fcm_req = captured_requests
        assert str(oauth_req.url) == "https://oauth2.googleapis.com/token"
        assert fcm_req.headers["Authorization"] == "Bearer ya29.mock-google-oauth-token"
        sent_body = json.loads(fcm_req.content.decode("utf-8"))
        assert sent_body["message"]["token"] == "fcm_ios_device_token_abcdef123456"
        assert sent_body["message"]["android"]["notification"]["channel_id"] == "aquasense_critical"
        assert sent_body["message"]["apns"]["payload"]["aps"]["interruption-level"] == "time-sensitive"
        assert sent_body["message"]["data"]["deepLinkRoute"] == "/advisor"


def test_rtp_and_rtsp_stream_capture_worker_and_snapshot_endpoint():
    from app.services.stream_capture import CapturedFrame, StreamFrameCapturer

    capturer = StreamFrameCapturer(ffmpeg_binary="/usr/bin/ffmpeg")

    # Verify FFmpeg RTP command includes protocol whitelist for UDP/RTP/SDP
    rtp_cmd = capturer.build_ffmpeg_command("rtp://239.0.0.1:5004")
    assert "-protocol_whitelist" in rtp_cmd
    assert "file,udp,rtp,tcp" in rtp_cmd
    assert "rtp://239.0.0.1:5004" in rtp_cmd

    # Verify FFmpeg RTSP command enforces TCP transport
    rtsp_cmd = capturer.build_ffmpeg_command("rtsp://192.168.1.41:554/stream1")
    assert "-rtsp_transport" in rtsp_cmd
    assert "tcp" in rtsp_cmd

    # Inject stub capturer returning real JPEG header bytes to test full RTP worker -> snapshot flow
    class _FakeRtpCapturer(StreamFrameCapturer):
        async def capture_frame(self, stream_url: str | None) -> CapturedFrame:
            return CapturedFrame(
                jpeg_bytes=b"\xff\xd8\xff\xe0MOCK_RTP_JPEG_DATA\xff\xd9",
                capture_mode="ffmpeg_rtp_rtsp",
            )

    app = create_app(
        Settings(database_path=":memory:", mqtt_enabled=False),
        custom_capturer=_FakeRtpCapturer(),
    )

    with TestClient(app) as client:
        with client.websocket_connect("/ws/tanks/tank_planted_120/monitoring") as ws:
            start_res = client.post(
                "/api/v1/tanks/tank_planted_120/monitoring/start",
                json={
                    "streamUrl": "rtp://239.0.0.1:5004",
                    "intervalSeconds": 5,
                    "knownSpeciesIds": ["neon_innesa"],
                },
            )
            assert start_res.status_code == 200
            assert start_res.json()["mode"] == "rtp_live"

            pushed = ws.receive_json()
            assert "RTP" in pushed["titlePl"]
            assert "ffmpeg_rtp_rtsp" in pushed["summaryPl"]

            snap_res = client.get("/api/v1/tanks/tank_planted_120/monitoring/snapshot")
            assert snap_res.status_code == 200
            snap = snap_res.json()
            assert snap["captureMode"] == "ffmpeg_rtp_rtsp"
            assert snap["imageBase64"] != ""

            client.post("/api/v1/tanks/tank_planted_120/monitoring/stop")


def test_llm_setup_assistant_and_water_explain_fallback_and_gemini_http():
    import httpx
    from app.services.llm_assistant import LlmAssistantService

    # 1. Offline deterministic fallback (no API key)
    app_offline = create_app(
        Settings(database_path=":memory:", mqtt_enabled=False, gemini_api_key=""),
    )
    with TestClient(app_offline) as client:
        setup_res = client.post(
            "/api/v1/llm/setup-assistant",
            json={
                "userDescriptionPl": "Planuję akwarium morskie 180 litrów z błazenkami na wodzie RO.",
                "availableSpecies": [
                    {
                        "id": "blazenek_okoniowy",
                        "polishName": "Błazenek Ocellaris",
                        "waterType": "marine",
                        "minTankLiters": 80,
                    }
                ],
            },
        )
        assert setup_res.status_code == 200
        body = setup_res.json()
        assert body["inferredTankType"] == "marine"
        assert body["inferredVolumeLiters"] == 180.0
        assert "blazenek_okoniowy" in body["matchedSpeciesIds"]
        assert "nie gwarantują" in body["honestDisclaimerPl"]

        water_res = client.post(
            "/api/v1/llm/explain-water",
            json={
                "aquariumId": "tank_marine_180",
                "tankName": "Rafa Morska 180L",
                "tankType": "marine",
                "volumeLiters": 180.0,
                "speciesNamesPl": ["Błazenek Ocellaris"],
                "recentReadings": [
                    {
                        "recordedAt": "2026-12-04T12:00:00Z",
                        "source": "sensor",
                        "tempC": 25.0,
                        "ph": 8.2,
                        "nh3MgL": 0.0,
                        "no2MgL": 0.0,
                        "no3MgL": 5.0,
                        "salinityPpt": 37.2,
                    }
                ],
                "isStale": False,
                "freshnessLabelPl": "Świeży odczyt (2 min temu)",
            },
        )
        assert water_res.status_code == 200
        wbody = water_res.json()
        assert "zasolenie" in wbody["summaryPl"].lower()
        assert len(wbody["cautiousNextStepsPl"]) >= 2

    # 2. Live Gemini 2.5 Flash OpenAI-compatible HTTP contract (mocked transport)
    captured: list[httpx.Request] = []

    def handler(request: httpx.Request) -> httpx.Response:
        captured.append(request)
        sent = json.loads(request.content.decode("utf-8"))
        assert sent["model"] == "gemini-2.5-flash"
        assert sent["response_format"] == {"type": "json_object"}
        if "availableSpeciesCatalog" in sent["messages"][1]["content"]:
            content = json.dumps(
                {
                    "inferredNamePl": "Rafa Błazenków 180L",
                    "inferredVolumeLiters": 180.0,
                    "volumeWasGuessed": False,
                    "inferredTankType": "marine",
                    "inferredWaterSource": "roRemineralized",
                    "matchedSpeciesIds": ["blazenek_okoniowy"],
                    "importantUnknownsPl": ["Brak informacji o modelu odpieniacza."],
                    "checksWithReasons": [
                        {
                            "titlePl": "Pomiar zasolenia refraktometrem",
                            "whyItMattersPl": "Stabilne 33-35 ppt chroni ryby rafowe przed stresem osmotycznym.",
                            "isTankSpecific": True,
                        }
                    ],
                    "furtherResearchNotesPl": ["Doczytaj o dojrzewaniu żywej skały."],
                    "honestDisclaimerPl": "Lista nie gwarantuje bezpiecznego akwarium.",
                }
            )
        else:
            content = json.dumps(
                {
                    "summaryPl": "Zasolenie 37.2 ppt przekracza typowe 33-35.5 ppt — zweryfikuj refraktometr.",
                    "dataBasisUsedPl": ["Rafa Morska 180L: 37.2 ppt (sensor)"],
                    "staleOrMissingContextPl": ["Brak wpisu o ostatniej dolewce RODI."],
                    "cautiousNextStepsPl": ["Powtórz pomiar skalibrowanym refraktometrem."],
                    "uncertaintyDisclaimerPl": "Wsparcie decyzji, nie diagnoza weterynaryjna.",
                }
            )
        return httpx.Response(
            200,
            json={"choices": [{"message": {"content": content}}]},
        )

    mock_cfg = Settings(
        database_path=":memory:",
        mqtt_enabled=False,
        gemini_api_key="test-gemini-key-123",
    )
    mock_client = httpx.AsyncClient(transport=httpx.MockTransport(handler))
    llm_svc = LlmAssistantService(mock_cfg, http_client=mock_client)
    app_llm = create_app(mock_cfg, custom_llm_service=llm_svc)

    with TestClient(app_llm) as client:
        h = client.get("/health").json()
        assert h["llmConfigured"] is True
        assert h["llmModel"] == "gemini-2.5-flash"

        r1 = client.post(
            "/api/v1/llm/setup-assistant",
            json={
                "userDescriptionPl": "Chcę morskie 180L dla błazenków.",
                "availableSpecies": [
                    {
                        "id": "blazenek_okoniowy",
                        "polishName": "Błazenek Ocellaris",
                        "waterType": "marine",
                        "minTankLiters": 80,
                    }
                ],
            },
        )
        assert r1.status_code == 200
        assert r1.json()["providerUsed"] == "LLM (gemini-2.5-flash)"
        assert r1.json()["inferredNamePl"] == "Rafa Błazenków 180L"

        r2 = client.post(
            "/api/v1/llm/explain-water",
            json={
                "aquariumId": "tank_marine_180",
                "tankName": "Rafa Morska 180L",
                "tankType": "marine",
                "volumeLiters": 180.0,
            },
        )
        assert r2.status_code == 200
        assert r2.json()["providerUsed"] == "LLM (gemini-2.5-flash)"
        assert "37.2 ppt" in r2.json()["summaryPl"]

    assert len(captured) == 2
    assert captured[0].headers["Authorization"] == "Bearer test-gemini-key-123"
    assert "generativelanguage.googleapis.com" in str(captured[0].url)


def test_vision_vlm_gemini_enforces_story1_safety_prompt():
    import asyncio
    import httpx
    from datetime import datetime, timezone
    from app.schemas import VisionAnalyzeRequest
    from app.services.vision_pipeline import build_vision_pipeline

    captured: list[httpx.Request] = []

    def handler(request: httpx.Request) -> httpx.Response:
        captured.append(request)
        sent = json.loads(request.content.decode("utf-8"))
        sys_prompt = sent["messages"][0]["content"]
        assert "NEVER recommend or prescribe medications" in sys_prompt
        assert "NEVER a diagnosis" in sys_prompt
        return httpx.Response(
            200,
            json={
                "choices": [
                    {
                        "message": {
                            "content": json.dumps(
                                {
                                    "detections": [
                                        {
                                            "trackId": "ID-01",
                                            "normalizedRect": {
                                                "left": 0.2,
                                                "top": 0.3,
                                                "width": 0.2,
                                                "height": 0.15,
                                            },
                                            "speciesId": "blazenek_okoniowy",
                                            "speciesNamePl": "Błazenek Ocellaris",
                                            "speciesConfidence": 0.91,
                                            "behaviorTag": "flashing",
                                            "behaviorConfidence": 0.82,
                                            "diseaseFlag": "ich",
                                            "diseaseConfidence": 0.78,
                                        }
                                    ],
                                    "evidenceSummaryPl": "Widoczne drobne jasne punkty na płetwie — wymaga obejrzenia z bliska.",
                                    "uncertaintyNotePl": "Obserwacja z kamery nie zastępuje diagnozy weterynaryjnej.",
                                }
                            )
                        }
                    }
                ]
            },
        )

    cfg = Settings(
        database_path=":memory:",
        vision_provider="auto",
        gemini_api_key="test-gemini-vision-key",
    )
    mock_client = httpx.AsyncClient(transport=httpx.MockTransport(handler))
    pipeline = build_vision_pipeline(cfg, http_client=mock_client)

    res = asyncio.run(
        pipeline.analyze(
            VisionAnalyzeRequest(
                aquariumId="tank_marine_180",
                capturedAt=datetime.now(timezone.utc),
                imageBase64="ZmFrZV9qcGVn",
                knownSpeciesIds=["blazenek_okoniowy"],
            )
        )
    )
    assert res.engineName == "Vision LLM (gemini-2.5-flash)"
    assert len(res.detections) == 1
    assert res.detections[0].speciesNamePl == "Błazenek Ocellaris"
    assert "wymaga obejrzenia" in res.evidenceSummaryPl
    assert "diagnozy" in res.uncertaintyNotePl
    assert len(captured) == 1


def test_vertex_ai_express_aq_key_format():
    import asyncio
    import httpx
    from app.schemas import SetupAssistantRequest
    from app.services.llm_assistant import LlmAssistantService

    captured: list[httpx.Request] = []

    def handler(request: httpx.Request) -> httpx.Response:
        captured.append(request)
        assert "aiplatform.googleapis.com/v1/publishers/google/models/gemini-2.5-flash:generateContent" in str(
            request.url
        )
        assert "key=AQ.mock-vertex-express-key" in str(request.url)
        body = json.loads(request.content.decode("utf-8"))
        assert body["generationConfig"]["responseMimeType"] == "application/json"
        return httpx.Response(
            200,
            json={
                "candidates": [
                    {
                        "content": {
                            "parts": [
                                {
                                    "text": json.dumps(
                                        {
                                            "inferredNamePl": "Vertex Rafa 120L",
                                            "inferredVolumeLiters": 120.0,
                                            "volumeWasGuessed": False,
                                            "inferredTankType": "marine",
                                            "inferredWaterSource": "roRemineralized",
                                            "matchedSpeciesIds": [],
                                            "importantUnknownsPl": [],
                                            "checksWithReasons": [],
                                            "furtherResearchNotesPl": [],
                                            "honestDisclaimerPl": "Nie gwarantuje sukcesu.",
                                        }
                                    )
                                }
                            ]
                        }
                    }
                ]
            },
        )

    cfg = Settings(
        database_path=":memory:",
        gemini_api_key="AQ.mock-vertex-express-key",
    )
    svc = LlmAssistantService(
        cfg,
        http_client=httpx.AsyncClient(transport=httpx.MockTransport(handler)),
    )
    res = asyncio.run(
        svc.interpret_setup(
            SetupAssistantRequest(userDescriptionPl="Planuję rafę 120L")
        )
    )
    assert res.providerUsed == "LLM (gemini-2.5-flash)"
    assert res.inferredNamePl == "Vertex Rafa 120L"
    assert len(captured) == 1


