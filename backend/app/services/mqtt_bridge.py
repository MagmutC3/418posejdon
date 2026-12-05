from __future__ import annotations

import asyncio
import json
import logging
from datetime import datetime, timezone

import paho.mqtt.client as mqtt

from ..config import Settings
from ..database import BackendRepository
from ..schemas import MqttSensorPayload
from .advisor_rules import evaluate_sensor_alert
from .ws_manager import TankWebSocketManager

logger = logging.getLogger("aquasense.mqtt")


class MqttTelemetryBridge:
    """
    Optional MQTT subscriber listening on `aquasense/{tankId}/sensors/{sensorType}`
    for ESP32 / ESPHome / Home Assistant probes.
    """

    def __init__(
        self,
        settings: Settings,
        repo: BackendRepository,
        ws_manager: TankWebSocketManager,
    ) -> None:
        self._settings = settings
        self._repo = repo
        self._ws = ws_manager
        self._client: mqtt.Client | None = None
        self._loop: asyncio.AbstractEventLoop | None = None
        self.connected = False

    def start(self, loop: asyncio.AbstractEventLoop) -> None:
        if not self._settings.mqtt_enabled:
            return
        self._loop = loop
        try:
            client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
            if self._settings.mqtt_username:
                client.username_pw_set(
                    self._settings.mqtt_username,
                    self._settings.mqtt_password,
                )
            client.on_connect = self._on_connect
            client.on_disconnect = self._on_disconnect
            client.on_message = self._on_message
            client.connect_async(
                self._settings.mqtt_broker_host,
                self._settings.mqtt_broker_port,
                keepalive=60,
            )
            client.loop_start()
            self._client = client
        except Exception as exc:
            logger.warning("MQTT bridge failed to start (continuing offline): %s", exc)
            self.connected = False

    def stop(self) -> None:
        if self._client is not None:
            try:
                self._client.loop_stop()
                self._client.disconnect()
            except Exception:
                pass
            self._client = None
        self.connected = False

    def _on_connect(self, client: mqtt.Client, userdata, flags, reason_code, properties=None) -> None:
        self.connected = reason_code == 0
        if self.connected:
            client.subscribe(self._settings.mqtt_topic_pattern)
            logger.info("Subscribed to MQTT topic %s", self._settings.mqtt_topic_pattern)

    def _on_disconnect(self, client: mqtt.Client, userdata, disconnect_flags, reason_code, properties=None) -> None:
        self.connected = False

    def _on_message(self, client: mqtt.Client, userdata, msg: mqtt.MQTTMessage) -> None:
        try:
            raw = json.loads(msg.payload.decode("utf-8"))
            parts = msg.topic.split("/")
            if len(parts) >= 4 and "tankId" not in raw:
                raw["tankId"] = parts[1]
                raw["sensorType"] = parts[3]
            if "recordedAt" not in raw:
                raw["recordedAt"] = datetime.now(timezone.utc).isoformat()
            payload = MqttSensorPayload.model_validate(raw)
            self._repo.upsert_sensor_reading(payload)
            alert = evaluate_sensor_alert(payload)
            if alert is not None and self._loop is not None:
                self._repo.save_video_event(alert)
                asyncio.run_coroutine_threadsafe(
                    self._ws.broadcast_event(alert),
                    self._loop,
                )
        except Exception as exc:
            logger.warning("Failed to parse MQTT sensor message on %s: %s", msg.topic, exc)
