from __future__ import annotations

import asyncio
import sqlite3
import uuid
from contextlib import asynccontextmanager

from fastapi import Depends, FastAPI, Header, HTTPException, WebSocket, WebSocketDisconnect, status
from fastapi.middleware.cors import CORSMiddleware

from .config import Settings, settings as default_settings
from .database import BackendRepository
from .schemas import (
    AuthTokenResponse,
    DeviceRegisterRequest,
    DeviceTokenRecord,
    FcmDispatchReport,
    FcmTestPushRequest,
    HealthResponse,
    LoginRequest,
    MonitoringStartRequest,
    MonitoringWorkerStatus,
    MqttSensorPayload,
    RefreshRequest,
    RegisterRequest,
    SensorStateResponse,
    SetupAssistantRequest,
    SetupAssistantResponse,
    SnapshotResponse,
    UserProfileResponse,
    VideoEventLog,
    VisionAnalyzeRequest,
    VisionAnalyzeResponse,
    WaterExplainRequest,
    WaterExplainResponse,
    WaterReadingCreate,
)
from .services.advisor_rules import build_event_from_vision, evaluate_sensor_alert
from .services.fcm_service import GoogleFcmService
from .services.jwe_auth import JweAuthError, JweClaims, JweTokenService, hash_password, verify_password
from .services.llm_assistant import LlmAssistantService
from .services.mqtt_bridge import MqttTelemetryBridge
from .services.rtsp_worker import RtspMonitoringWorkerManager
from .services.stream_capture import StreamFrameCapturer
from .services.vision_pipeline import build_vision_pipeline
from .services.ws_manager import TankWebSocketManager


def create_app(
    custom_settings: Settings | None = None,
    custom_fcm_service: GoogleFcmService | None = None,
    custom_capturer: StreamFrameCapturer | None = None,
    custom_llm_service: LlmAssistantService | None = None,
) -> FastAPI:
    cfg = custom_settings or default_settings
    repo = BackendRepository(cfg.database_path)
    vision = build_vision_pipeline(cfg)
    llm_service = custom_llm_service or LlmAssistantService(cfg)
    ws_manager = TankWebSocketManager()
    jwe_service = JweTokenService(
        secret=cfg.jwe_secret_key,
        access_ttl_minutes=cfg.jwe_access_ttl_minutes,
        refresh_ttl_days=cfg.jwe_refresh_ttl_days,
    )
    fcm_service = custom_fcm_service or GoogleFcmService(cfg)
    worker_manager = RtspMonitoringWorkerManager(
        repo=repo,
        vision=vision,
        ws_manager=ws_manager,
        fcm_service=fcm_service,
        capturer=custom_capturer,
    )
    mqtt_bridge = MqttTelemetryBridge(settings=cfg, repo=repo, ws_manager=ws_manager)

    @asynccontextmanager
    async def lifespan(_app: FastAPI):
        loop = asyncio.get_running_loop()
        mqtt_bridge.start(loop)
        try:
            yield
        finally:
            await worker_manager.stop_all()
            mqtt_bridge.stop()
            repo.close()

    app = FastAPI(
        title=cfg.app_name,
        version=cfg.version,
        description=(
            "Phase 2 Production Backend for AquaSense AI / Posejdon: "
            "Gemini 2.5 Flash LLM & Vision AI, RFC 7516 JWE Authentication, Google FCM HTTP v1 Push, 24/7 RTP/RTSP workers, WebSocket, and MQTT IoT."
        ),
        lifespan=lifespan,
    )

    app.add_middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    # Expose state for diagnostics & tests
    app.state.repo = repo
    app.state.ws_manager = ws_manager
    app.state.worker_manager = worker_manager
    app.state.mqtt_bridge = mqtt_bridge
    app.state.jwe_service = jwe_service
    app.state.fcm_service = fcm_service
    app.state.llm_service = llm_service

    def _extract_bearer(authorization: str | None) -> str | None:
        if not authorization:
            return None
        parts = authorization.split(" ", 1)
        if len(parts) == 2 and parts[0].lower() == "bearer":
            return parts[1].strip()
        return None

    async def verify_auth(authorization: str | None = Header(default=None)) -> JweClaims | None:
        """
        Accepts RFC 7516 JWE Bearer tokens OR legacy static `AQUASENSE_API_KEY`.
        Always validates a provided Bearer token; enforces presence when `auth_required=True` or `api_key` is set.
        """
        token = _extract_bearer(authorization)
        if token is not None:
            if cfg.api_key and token == cfg.api_key:
                return None
            try:
                return jwe_service.decrypt_and_verify(token, expected_type="access")
            except JweAuthError as exc:
                raise HTTPException(
                    status_code=status.HTTP_401_UNAUTHORIZED,
                    detail=str(exc),
                ) from exc

        if cfg.auth_required or cfg.api_key:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Wymagana autoryzacja tokenem JWE (nagłówek Authorization: Bearer <token>).",
            )
        return None

    async def require_jwe_user(authorization: str | None = Header(default=None)) -> JweClaims:
        token = _extract_bearer(authorization)
        if not token:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Brak tokena JWE w nagłówku Authorization.",
            )
        try:
            return jwe_service.decrypt_and_verify(token, expected_type="access")
        except JweAuthError as exc:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail=str(exc),
            ) from exc

    # -------------------------------------------------------------------------
    # Health & Diagnostics
    # -------------------------------------------------------------------------

    @app.get("/health", response_model=HealthResponse, tags=["System"])
    async def health() -> HealthResponse:
        effective_vision = (
            "vlm_http"
            if (
                cfg.vision_provider == "vlm_http"
                or (cfg.vision_provider == "auto" and bool(cfg.effective_vlm_api_key))
            )
            else "heuristic"
        )
        return HealthResponse(
            appName=cfg.app_name,
            version=cfg.version,
            visionProvider=effective_vision,
            mqttConnected=mqtt_bridge.connected,
            activeWorkers=worker_manager.active_count,
            activeWebSockets=ws_manager.total_connections,
            fcmConfigured=fcm_service.is_configured,
            jweAuthEnabled=True,
            llmConfigured=cfg.is_llm_configured,
            llmModel=cfg.llm_model,
        )

    # -------------------------------------------------------------------------
    # User Authentication (RFC 7516 JWE Encrypted Tokens)
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/auth/register",
        response_model=AuthTokenResponse,
        status_code=status.HTTP_201_CREATED,
        tags=["Auth (JWE)"],
    )
    async def register_user(req: RegisterRequest) -> AuthTokenResponse:
        user_id = f"usr_{uuid.uuid4().hex[:12]}"
        try:
            profile = repo.create_user(
                user_id=user_id,
                email=req.email,
                display_name=req.displayName,
                password_hash=hash_password(req.password),
            )
        except sqlite3.IntegrityError as exc:
            raise HTTPException(
                status_code=status.HTTP_409_CONFLICT,
                detail="Konto z tym adresem e-mail już istnieje.",
            ) from exc

        access, refresh, expires_in = jwe_service.create_token_pair(
            user_id=profile.id,
            email=profile.email,
            display_name=profile.displayName,
        )
        return AuthTokenResponse(
            accessToken=access,
            refreshToken=refresh,
            expiresInSeconds=expires_in,
            user=profile,
        )

    @app.post(
        "/api/v1/auth/login",
        response_model=AuthTokenResponse,
        tags=["Auth (JWE)"],
    )
    async def login_user(req: LoginRequest) -> AuthTokenResponse:
        found = repo.get_user_by_email(req.email)
        if found is None or not verify_password(req.password, found[1]):
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Nieprawidłowy adres e-mail lub hasło.",
            )
        profile = found[0]
        access, refresh, expires_in = jwe_service.create_token_pair(
            user_id=profile.id,
            email=profile.email,
            display_name=profile.displayName,
        )
        return AuthTokenResponse(
            accessToken=access,
            refreshToken=refresh,
            expiresInSeconds=expires_in,
            user=profile,
        )

    @app.post(
        "/api/v1/auth/refresh",
        response_model=AuthTokenResponse,
        tags=["Auth (JWE)"],
    )
    async def refresh_jwe_tokens(req: RefreshRequest) -> AuthTokenResponse:
        try:
            claims = jwe_service.decrypt_and_verify(
                req.refreshToken,
                expected_type="refresh",
            )
        except JweAuthError as exc:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail=str(exc),
            ) from exc

        profile = repo.get_user_by_id(claims.sub)
        if profile is None:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="Użytkownik nie istnieje.",
            )
        access, refresh, expires_in = jwe_service.create_token_pair(
            user_id=profile.id,
            email=profile.email,
            display_name=profile.displayName,
        )
        return AuthTokenResponse(
            accessToken=access,
            refreshToken=refresh,
            expiresInSeconds=expires_in,
            user=profile,
        )

    @app.get(
        "/api/v1/auth/me",
        response_model=UserProfileResponse,
        tags=["Auth (JWE)"],
    )
    async def get_current_user(
        claims: JweClaims = Depends(require_jwe_user),
    ) -> UserProfileResponse:
        profile = repo.get_user_by_id(claims.sub)
        if profile is None:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="Profil użytkownika nie został znaleziony.",
            )
        return profile

    # -------------------------------------------------------------------------
    # Google FCM Remote Push Device Management
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/devices/register",
        response_model=DeviceTokenRecord,
        tags=["Remote Push (Google FCM v1)"],
    )
    async def register_device(
        req: DeviceRegisterRequest,
        claims: JweClaims | None = Depends(verify_auth),
    ) -> DeviceTokenRecord:
        return repo.upsert_device_token(req, user_id=claims.sub if claims else None)

    @app.get(
        "/api/v1/devices",
        response_model=list[DeviceTokenRecord],
        dependencies=[Depends(verify_auth)],
        tags=["Remote Push (Google FCM v1)"],
    )
    async def list_devices(aquariumId: str | None = None) -> list[DeviceTokenRecord]:
        return repo.list_device_tokens(aquarium_id=aquariumId)

    @app.delete(
        "/api/v1/devices/{token}",
        dependencies=[Depends(verify_auth)],
        tags=["Remote Push (Google FCM v1)"],
    )
    async def unregister_device(token: str) -> dict[str, bool]:
        removed = repo.delete_device_token(token)
        return {"deleted": removed}

    @app.post(
        "/api/v1/devices/test-push",
        response_model=FcmDispatchReport,
        dependencies=[Depends(verify_auth)],
        tags=["Remote Push (Google FCM v1)"],
    )
    async def send_test_fcm_push(req: FcmTestPushRequest) -> FcmDispatchReport:
        devices = repo.list_device_tokens(req.aquariumId)
        return await fcm_service.send_to_devices(
            devices=devices,
            title=req.titlePl,
            body=req.bodyPl,
            severity=req.severity,
            aquarium_id=req.aquariumId,
            deep_link_route=req.deepLinkRoute,
            event_id=f"test_{uuid.uuid4().hex[:8]}",
        )

    # -------------------------------------------------------------------------
    # Vision AI Frame Analysis (Matches Flutter RemoteVisionApiEngine)
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/vision/analyze",
        response_model=VisionAnalyzeResponse,
        dependencies=[Depends(verify_auth)],
        tags=["Vision AI"],
    )
    async def analyze_vision_frame(req: VisionAnalyzeRequest) -> VisionAnalyzeResponse:
        result = await vision.analyze(req)
        event = build_event_from_vision(req.aquariumId, result)
        if event is not None:
            repo.save_video_event(event)
            await ws_manager.broadcast_event(event)
            if event.severity != "info":
                devices = repo.list_device_tokens(req.aquariumId)
                await fcm_service.dispatch_event_alert(event, devices)
        return result

    # -------------------------------------------------------------------------
    # 24/7 Headless RTSP Monitoring Workers
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/tanks/{tank_id}/monitoring/start",
        response_model=MonitoringWorkerStatus,
        dependencies=[Depends(verify_auth)],
        tags=["Monitoring 24/7"],
    )
    async def start_monitoring(
        tank_id: str,
        req: MonitoringStartRequest,
    ) -> MonitoringWorkerStatus:
        return await worker_manager.start_worker(tank_id, req)

    @app.post(
        "/api/v1/tanks/{tank_id}/monitoring/stop",
        response_model=MonitoringWorkerStatus,
        dependencies=[Depends(verify_auth)],
        tags=["Monitoring 24/7"],
    )
    async def stop_monitoring(tank_id: str) -> MonitoringWorkerStatus:
        return await worker_manager.stop_worker(tank_id)

    @app.get(
        "/api/v1/tanks/{tank_id}/monitoring/status",
        response_model=MonitoringWorkerStatus,
        dependencies=[Depends(verify_auth)],
        tags=["Monitoring 24/7"],
    )
    async def monitoring_status(tank_id: str) -> MonitoringWorkerStatus:
        return worker_manager.get_status(tank_id)

    @app.get(
        "/api/v1/tanks/{tank_id}/monitoring/snapshot",
        response_model=SnapshotResponse,
        dependencies=[Depends(verify_auth)],
        tags=["Monitoring 24/7"],
    )
    async def monitoring_snapshot(tank_id: str) -> SnapshotResponse:
        return worker_manager.get_latest_snapshot(tank_id)

    @app.get(
        "/api/v1/tanks/{tank_id}/events",
        response_model=list[VideoEventLog],
        dependencies=[Depends(verify_auth)],
        tags=["Monitoring 24/7"],
    )
    async def list_events(tank_id: str, limit: int = 50) -> list[VideoEventLog]:
        return repo.list_video_events(tank_id, limit=min(max(limit, 1), 200))

    # -------------------------------------------------------------------------
    # IoT Sensor Telemetry (HTTP & MQTT ESP32 Compatible)
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/tanks/{tank_id}/sensors/ingest",
        response_model=SensorStateResponse,
        dependencies=[Depends(verify_auth)],
        tags=["Sensors IoT"],
    )
    async def ingest_sensor(
        tank_id: str,
        payload: MqttSensorPayload,
    ) -> SensorStateResponse:
        normalized = payload.model_copy(update={"tankId": tank_id})
        saved = repo.upsert_sensor_reading(normalized)
        alert = evaluate_sensor_alert(normalized)
        if alert is not None:
            repo.save_video_event(alert)
            await ws_manager.broadcast_event(alert)
            devices = repo.list_device_tokens(tank_id)
            await fcm_service.dispatch_event_alert(alert, devices)
        return saved

    @app.get(
        "/api/v1/tanks/{tank_id}/sensors",
        response_model=list[SensorStateResponse],
        dependencies=[Depends(verify_auth)],
        tags=["Sensors IoT"],
    )
    async def get_tank_sensors(tank_id: str) -> list[SensorStateResponse]:
        return repo.list_sensors(tank_id)

    # -------------------------------------------------------------------------
    # Water Readings Sync
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/tanks/{tank_id}/water",
        response_model=WaterReadingCreate,
        dependencies=[Depends(verify_auth)],
        tags=["Water Parameters"],
    )
    async def save_water_reading(
        tank_id: str,
        reading: WaterReadingCreate,
    ) -> WaterReadingCreate:
        normalized = reading.model_copy(update={"aquariumId": tank_id})
        return repo.insert_water_reading(normalized)

    @app.get(
        "/api/v1/tanks/{tank_id}/water/latest",
        response_model=WaterReadingCreate | None,
        dependencies=[Depends(verify_auth)],
        tags=["Water Parameters"],
    )
    async def latest_water_reading(tank_id: str) -> WaterReadingCreate | None:
        return repo.get_latest_water_reading(tank_id)

    # -------------------------------------------------------------------------
    # Grounded LLM Assistant Endpoints (Story 2: Maya & Story 3: Sam)
    # -------------------------------------------------------------------------

    @app.post(
        "/api/v1/llm/setup-assistant",
        response_model=SetupAssistantResponse,
        dependencies=[Depends(verify_auth)],
        tags=["LLM Assistant"],
    )
    async def llm_setup_assistant(
        payload: SetupAssistantRequest,
    ) -> SetupAssistantResponse:
        return await llm_service.interpret_setup(payload)

    @app.post(
        "/api/v1/llm/explain-water",
        response_model=WaterExplainResponse,
        dependencies=[Depends(verify_auth)],
        tags=["LLM Assistant"],
    )
    async def llm_explain_water(
        payload: WaterExplainRequest,
    ) -> WaterExplainResponse:
        return await llm_service.explain_water(payload)

    # -------------------------------------------------------------------------
    # Real-Time 24/7 WebSocket Event Stream (Accepts JWE Token or API Key)
    # -------------------------------------------------------------------------

    @app.websocket("/ws/tanks/{tank_id}/monitoring")
    async def ws_tank_monitoring(websocket: WebSocket, tank_id: str) -> None:
        token = websocket.query_params.get("token") or _extract_bearer(
            websocket.headers.get("authorization")
        )
        if token:
            valid = bool(cfg.api_key and token == cfg.api_key)
            if not valid:
                try:
                    jwe_service.decrypt_and_verify(token, expected_type="access")
                    valid = True
                except JweAuthError:
                    valid = False
            if not valid:
                await websocket.close(code=4401)
                return
        elif cfg.auth_required or cfg.api_key:
            await websocket.close(code=4401)
            return

        await ws_manager.connect(tank_id, websocket)
        try:
            for recent in reversed(repo.list_video_events(tank_id, limit=5)):
                await websocket.send_json(recent.model_dump(mode="json"))

            while True:
                msg = await websocket.receive_text()
                if msg == "ping":
                    await websocket.send_text("pong")
        except WebSocketDisconnect:
            ws_manager.disconnect(tank_id, websocket)
        except Exception:
            ws_manager.disconnect(tank_id, websocket)

    return app


app = create_app()
