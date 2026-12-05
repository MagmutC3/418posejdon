import os
from pathlib import Path

from pydantic_settings import BaseSettings, SettingsConfigDict

GEMINI_OPENAI_CHAT_URL = (
    "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions"
)
VERTEX_EXPRESS_MODEL_URL_TEMPLATE = (
    "https://aiplatform.googleapis.com/v1/publishers/google/models/{model}:generateContent"
)
_BACKEND_ENV_FILE = str(Path(__file__).resolve().parent.parent / ".env")


class Settings(BaseSettings):
    """Configuration for AquaSense AI Phase 2 Backend (JWE Auth, Google FCM v1, WebSocket, MQTT, Gemini LLM/VLM)."""

    model_config = SettingsConfigDict(
        env_prefix="AQUASENSE_",
        env_file=_BACKEND_ENV_FILE,
        extra="ignore",
    )

    app_name: str = "AquaSense AI / Posejdon Backend"
    version: str = "2.2.0"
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

    # Multimodal Vision & Text LLM (Gemini 2.5 Flash default; supports Google AI Studio, Vertex AI Express AQ.*, OpenAI, Groq, Ollama)
    vision_provider: str = "auto"  # "auto" (uses VLM if key set, else heuristic), "heuristic", "vlm_http"
    gemini_api_key: str = ""
    llm_endpoint_url: str = GEMINI_OPENAI_CHAT_URL
    llm_api_key: str = ""
    llm_model: str = "gemini-2.5-flash"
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

    # 24/7 RTSP/RTP Worker defaults
    default_sampling_interval_sec: int = 5

    @property
    def effective_llm_api_key(self) -> str:
        return (
            self.gemini_api_key
            or self.llm_api_key
            or self.vlm_api_key
            or os.environ.get("GEMINI_API_KEY", "")
            or os.environ.get("OPENAI_API_KEY", "")
        ).strip()

    @property
    def effective_llm_endpoint_url(self) -> str:
        return (self.llm_endpoint_url or self.vlm_endpoint_url or GEMINI_OPENAI_CHAT_URL).strip()

    @property
    def effective_vlm_endpoint_url(self) -> str:
        return (self.vlm_endpoint_url or self.llm_endpoint_url or GEMINI_OPENAI_CHAT_URL).strip()

    @property
    def effective_vlm_api_key(self) -> str:
        return (self.vlm_api_key or self.effective_llm_api_key).strip()

    @property
    def is_llm_configured(self) -> bool:
        return bool(self.effective_llm_api_key and self.effective_llm_endpoint_url)

    def vertex_express_url(self, model: str) -> str:
        return VERTEX_EXPRESS_MODEL_URL_TEMPLATE.format(model=model)


settings = Settings()
