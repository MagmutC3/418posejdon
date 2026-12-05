from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Configuration for AquaSense AI Phase 2 Backend (JWE Auth, Google FCM v1, WebSocket, MQTT)."""

    model_config = SettingsConfigDict(
        env_prefix="AQUASENSE_",
        env_file=".env",
        extra="ignore",
    )

    app_name: str = "AquaSense AI Backend (Etap 2)"
    version: str = "2.1.0"
    api_key: str = ""  # Optional static API key (legacy / device-to-device)
    database_path: str = "aquasense_backend.sqlite"

    # JWE (RFC 7516) Encrypted Token Authentication
    auth_required: bool = False  # Set true in production to require JWE Bearer token on all API/WS routes
    jwe_secret_key: str = "aquasense-dev-jwe-secret-change-in-production-32b"
    jwe_access_ttl_minutes: int = 60
    jwe_refresh_ttl_days: int = 30

    # Google Firebase Cloud Messaging (FCM HTTP v1 API)
    fcm_project_id: str = ""
    fcm_service_account_json_path: str = ""
    fcm_service_account_json: str = ""
    fcm_api_base_url: str = "https://fcm.googleapis.com"
    fcm_oauth_token_url: str = "https://oauth2.googleapis.com/token"

    # Vision pipeline provider: "heuristic" (default offline-safe), "vlm_http" (OpenAI/Gemini-compatible)
    vision_provider: str = "heuristic"
    vlm_endpoint_url: str = ""
    vlm_api_key: str = ""
    vlm_model: str = "gemini-2.5-flash"

    # MQTT IoT Bridge (ESP32 / ESPHome / Home Assistant)
    mqtt_enabled: bool = False
    mqtt_broker_host: str = "localhost"
    mqtt_broker_port: int = 1883
    mqtt_username: str = ""
    mqtt_password: str = ""
    mqtt_topic_pattern: str = "aquasense/+/sensors/+"

    # 24/7 RTSP Worker defaults
    default_sampling_interval_sec: int = 5


settings = Settings()
