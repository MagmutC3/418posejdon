from __future__ import annotations

import json
import sqlite3
import threading
from datetime import datetime, timezone
from pathlib import Path

from .schemas import (
    DeviceRegisterRequest,
    DeviceTokenRecord,
    MqttSensorPayload,
    SensorStateResponse,
    UserProfileResponse,
    VideoEventLog,
    VideoFrameDetection,
    WaterReadingCreate,
)


class BackendRepository:
    """Thread-safe SQLite repository storing users, FCM device tokens, 24/7 video events, IoT sensors, and water readings."""

    def __init__(self, db_path: str) -> None:
        self._db_path = db_path
        self._lock = threading.Lock()
        if db_path != ":memory:":
            Path(db_path).parent.mkdir(parents=True, exist_ok=True)
        self._conn = sqlite3.connect(db_path, check_same_thread=False)
        self._conn.row_factory = sqlite3.Row
        self._init_schema()

    def _init_schema(self) -> None:
        with self._lock, self._conn:
            self._conn.executescript(
                """
                CREATE TABLE IF NOT EXISTS users (
                    id TEXT PRIMARY KEY,
                    email TEXT NOT NULL UNIQUE,
                    display_name TEXT NOT NULL,
                    password_hash TEXT NOT NULL,
                    created_at TEXT NOT NULL
                );

                CREATE TABLE IF NOT EXISTS device_tokens (
                    token TEXT PRIMARY KEY,
                    user_id TEXT,
                    platform TEXT NOT NULL,
                    aquarium_ids_json TEXT NOT NULL DEFAULT '[]',
                    updated_at TEXT NOT NULL
                );

                CREATE TABLE IF NOT EXISTS sensor_telemetry (
                    tank_id TEXT NOT NULL,
                    sensor_type TEXT NOT NULL,
                    value REAL NOT NULL,
                    unit TEXT NOT NULL,
                    status TEXT NOT NULL,
                    battery_pct INTEGER,
                    rssi_dbm INTEGER,
                    recorded_at TEXT NOT NULL,
                    PRIMARY KEY (tank_id, sensor_type)
                );

                CREATE TABLE IF NOT EXISTS water_readings (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    aquarium_id TEXT NOT NULL,
                    recorded_at TEXT NOT NULL,
                    source TEXT NOT NULL,
                    temp_c REAL NOT NULL,
                    ph REAL NOT NULL,
                    nh3_mg_l REAL NOT NULL,
                    no2_mg_l REAL NOT NULL,
                    no3_mg_l REAL NOT NULL,
                    gh_dgh REAL NOT NULL,
                    kh_dkh REAL NOT NULL,
                    tds_ppm REAL NOT NULL,
                    salinity_ppt REAL NOT NULL,
                    dissolved_o2_mg_l REAL NOT NULL,
                    co2_ppm REAL NOT NULL
                );

                CREATE TABLE IF NOT EXISTS video_events (
                    id TEXT PRIMARY KEY,
                    aquarium_id TEXT NOT NULL,
                    timestamp TEXT NOT NULL,
                    event_type TEXT NOT NULL,
                    severity TEXT NOT NULL,
                    title_pl TEXT NOT NULL,
                    summary_pl TEXT NOT NULL,
                    confidence REAL NOT NULL,
                    snapshot_ref TEXT NOT NULL,
                    detections_json TEXT NOT NULL,
                    is_reviewed INTEGER NOT NULL DEFAULT 0
                );
                """
            )

    def close(self) -> None:
        with self._lock:
            self._conn.close()

    # ---- Sensor Telemetry ----

    def upsert_sensor_reading(self, payload: MqttSensorPayload) -> SensorStateResponse:
        status = "lowBattery" if (payload.batteryPct is not None and payload.batteryPct < 15) else "online"
        iso_ts = payload.recordedAt.astimezone(timezone.utc).isoformat()
        with self._lock, self._conn:
            self._conn.execute(
                """
                INSERT INTO sensor_telemetry (
                    tank_id, sensor_type, value, unit, status, battery_pct, rssi_dbm, recorded_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                ON CONFLICT(tank_id, sensor_type) DO UPDATE SET
                    value = excluded.value,
                    unit = excluded.unit,
                    status = excluded.status,
                    battery_pct = excluded.battery_pct,
                    rssi_dbm = excluded.rssi_dbm,
                    recorded_at = excluded.recorded_at
                """,
                (
                    payload.tankId,
                    payload.sensorType,
                    payload.value,
                    payload.unit,
                    status,
                    payload.batteryPct,
                    payload.rssiDbm,
                    iso_ts,
                ),
            )
        return SensorStateResponse(
            tankId=payload.tankId,
            sensorType=payload.sensorType,
            value=payload.value,
            unit=payload.unit,
            status=status,
            batteryPct=payload.batteryPct,
            rssiDbm=payload.rssiDbm,
            recordedAt=payload.recordedAt,
            mqttTopic=f"aquasense/{payload.tankId}/sensors/{payload.sensorType}",
        )

    def list_sensors(self, tank_id: str) -> list[SensorStateResponse]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT * FROM sensor_telemetry WHERE tank_id = ? ORDER BY sensor_type ASC",
                (tank_id,),
            ).fetchall()
        return [
            SensorStateResponse(
                tankId=r["tank_id"],
                sensorType=r["sensor_type"],
                value=r["value"],
                unit=r["unit"],
                status=r["status"],
                batteryPct=r["battery_pct"],
                rssiDbm=r["rssi_dbm"],
                recordedAt=datetime.fromisoformat(r["recorded_at"]),
                mqttTopic=f"aquasense/{r['tank_id']}/sensors/{r['sensor_type']}",
            )
            for r in rows
        ]

    # ---- Water Readings ----

    def insert_water_reading(self, reading: WaterReadingCreate) -> WaterReadingCreate:
        iso_ts = reading.recordedAt.astimezone(timezone.utc).isoformat()
        with self._lock, self._conn:
            self._conn.execute(
                """
                INSERT INTO water_readings (
                    aquarium_id, recorded_at, source, temp_c, ph, nh3_mg_l, no2_mg_l,
                    no3_mg_l, gh_dgh, kh_dkh, tds_ppm, salinity_ppt, dissolved_o2_mg_l, co2_ppm
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    reading.aquariumId,
                    iso_ts,
                    reading.source,
                    reading.tempC,
                    reading.ph,
                    reading.nh3MgL,
                    reading.no2MgL,
                    reading.no3MgL,
                    reading.ghDgh,
                    reading.khDkh,
                    reading.tdsPpm,
                    reading.salinityPpt,
                    reading.dissolvedO2MgL,
                    reading.co2Ppm,
                ),
            )
        return reading

    def get_latest_water_reading(self, aquarium_id: str) -> WaterReadingCreate | None:
        with self._lock:
            r = self._conn.execute(
                "SELECT * FROM water_readings WHERE aquarium_id = ? ORDER BY recorded_at DESC LIMIT 1",
                (aquarium_id,),
            ).fetchone()
        if r is None:
            return None
        return WaterReadingCreate(
            aquariumId=r["aquarium_id"],
            recordedAt=datetime.fromisoformat(r["recorded_at"]),
            source=r["source"],
            tempC=r["temp_c"],
            ph=r["ph"],
            nh3MgL=r["nh3_mg_l"],
            no2MgL=r["no2_mg_l"],
            no3MgL=r["no3_mg_l"],
            ghDgh=r["gh_dgh"],
            khDkh=r["kh_dkh"],
            tdsPpm=r["tds_ppm"],
            salinityPpt=r["salinity_ppt"],
            dissolvedO2MgL=r["dissolved_o2_mg_l"],
            co2Ppm=r["co2_ppm"],
        )

    # ---- 24/7 Video Events ----

    def save_video_event(self, event: VideoEventLog) -> VideoEventLog:
        iso_ts = event.timestamp.astimezone(timezone.utc).isoformat()
        det_json = json.dumps([d.model_dump() for d in event.detections])
        with self._lock, self._conn:
            self._conn.execute(
                """
                INSERT INTO video_events (
                    id, aquarium_id, timestamp, event_type, severity, title_pl,
                    summary_pl, confidence, snapshot_ref, detections_json, is_reviewed
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                ON CONFLICT(id) DO UPDATE SET
                    summary_pl = excluded.summary_pl,
                    is_reviewed = excluded.is_reviewed
                """,
                (
                    event.id,
                    event.aquariumId,
                    iso_ts,
                    event.eventType,
                    event.severity,
                    event.titlePl,
                    event.summaryPl,
                    event.confidence,
                    event.snapshotRef,
                    det_json,
                    1 if event.isReviewed else 0,
                ),
            )
        return event

    def list_video_events(self, aquarium_id: str, limit: int = 50) -> list[VideoEventLog]:
        with self._lock:
            rows = self._conn.execute(
                """
                SELECT * FROM video_events
                WHERE aquarium_id = ?
                ORDER BY timestamp DESC
                LIMIT ?
                """,
                (aquarium_id, limit),
            ).fetchall()
        results: list[VideoEventLog] = []
        for r in rows:
            raw_dets = json.loads(r["detections_json"]) if r["detections_json"] else []
            results.append(
                VideoEventLog(
                    id=r["id"],
                    aquariumId=r["aquarium_id"],
                    timestamp=datetime.fromisoformat(r["timestamp"]),
                    eventType=r["event_type"],
                    severity=r["severity"],
                    titlePl=r["title_pl"],
                    summaryPl=r["summary_pl"],
                    confidence=r["confidence"],
                    snapshotRef=r["snapshot_ref"],
                    detections=[VideoFrameDetection.model_validate(d) for d in raw_dets],
                    isReviewed=bool(r["is_reviewed"]),
                )
            )
        return results

    # ---- Users (JWE Authentication) ----

    def create_user(
        self,
        *,
        user_id: str,
        email: str,
        display_name: str,
        password_hash: str,
    ) -> UserProfileResponse:
        now = datetime.now(timezone.utc)
        normalized_email = email.strip().lower()
        with self._lock, self._conn:
            self._conn.execute(
                """
                INSERT INTO users (id, email, display_name, password_hash, created_at)
                VALUES (?, ?, ?, ?, ?)
                """,
                (user_id, normalized_email, display_name.strip(), password_hash, now.isoformat()),
            )
        return UserProfileResponse(
            id=user_id,
            email=normalized_email,
            displayName=display_name.strip(),
            createdAt=now,
        )

    def get_user_by_email(self, email: str) -> tuple[UserProfileResponse, str] | None:
        normalized = email.strip().lower()
        with self._lock:
            r = self._conn.execute(
                "SELECT * FROM users WHERE email = ?",
                (normalized,),
            ).fetchone()
        if r is None:
            return None
        profile = UserProfileResponse(
            id=r["id"],
            email=r["email"],
            displayName=r["display_name"],
            createdAt=datetime.fromisoformat(r["created_at"]),
        )
        return profile, str(r["password_hash"])

    def get_user_by_id(self, user_id: str) -> UserProfileResponse | None:
        with self._lock:
            r = self._conn.execute(
                "SELECT * FROM users WHERE id = ?",
                (user_id,),
            ).fetchone()
        if r is None:
            return None
        return UserProfileResponse(
            id=r["id"],
            email=r["email"],
            displayName=r["display_name"],
            createdAt=datetime.fromisoformat(r["created_at"]),
        )

    # ---- FCM Device Tokens ----

    def upsert_device_token(
        self,
        req: DeviceRegisterRequest,
        user_id: str | None = None,
    ) -> DeviceTokenRecord:
        now = datetime.now(timezone.utc)
        with self._lock, self._conn:
            self._conn.execute(
                """
                INSERT INTO device_tokens (token, user_id, platform, aquarium_ids_json, updated_at)
                VALUES (?, ?, ?, ?, ?)
                ON CONFLICT(token) DO UPDATE SET
                    user_id = COALESCE(excluded.user_id, device_tokens.user_id),
                    platform = excluded.platform,
                    aquarium_ids_json = excluded.aquarium_ids_json,
                    updated_at = excluded.updated_at
                """,
                (
                    req.token,
                    user_id,
                    req.platform,
                    json.dumps(req.aquariumIds),
                    now.isoformat(),
                ),
            )
        return DeviceTokenRecord(
            token=req.token,
            userId=user_id,
            platform=req.platform,
            aquariumIds=req.aquariumIds,
            updatedAt=now,
        )

    def delete_device_token(self, token: str) -> bool:
        with self._lock, self._conn:
            cur = self._conn.execute("DELETE FROM device_tokens WHERE token = ?", (token,))
            return cur.rowcount > 0

    def list_device_tokens(self, aquarium_id: str | None = None) -> list[DeviceTokenRecord]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT * FROM device_tokens ORDER BY updated_at DESC"
            ).fetchall()
        devices: list[DeviceTokenRecord] = []
        for r in rows:
            aquariums = json.loads(r["aquarium_ids_json"]) if r["aquarium_ids_json"] else []
            if aquarium_id and aquariums and aquarium_id not in aquariums:
                continue
            devices.append(
                DeviceTokenRecord(
                    token=r["token"],
                    userId=r["user_id"],
                    platform=r["platform"],
                    aquariumIds=aquariums,
                    updatedAt=datetime.fromisoformat(r["updated_at"]),
                )
            )
        return devices
