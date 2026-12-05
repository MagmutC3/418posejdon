from __future__ import annotations

import uuid
from datetime import datetime, timezone

from ..schemas import MqttSensorPayload, VideoEventLog, VisionAnalyzeResponse


def evaluate_sensor_alert(payload: MqttSensorPayload) -> VideoEventLog | None:
    """Evaluates an incoming MQTT/HTTP IoT sensor reading and returns a Polish alert event if critical/warning."""
    now = datetime.now(timezone.utc)

    if payload.sensorType == "leakDetector" and payload.value > 0:
        return VideoEventLog(
            id=f"evt_leak_{uuid.uuid4().hex[:10]}",
            aquariumId=payload.tankId,
            timestamp=now,
            eventType="motionSpike",
            severity="critical",
            titlePl="ALARM WYCIEKU WODY (Czujnik MQTT)!",
            summaryPl="Czujnik wycieku pod szafką wykrył wilgoć! Natychmiast sprawdź węże i filtr kubełkowy.",
            confidence=1.0,
        )

    if payload.sensorType in ("temperature", "heaterController"):
        if payload.value >= 30.0 or payload.value <= 18.0:
            return VideoEventLog(
                id=f"evt_temp_{uuid.uuid4().hex[:10]}",
                aquariumId=payload.tankId,
                timestamp=now,
                eventType="behaviorAnomaly",
                severity="critical",
                titlePl=f"Krytyczna temperatura wody: {payload.value:.1f}°C",
                summaryPl=(
                    "Sonda IoT wykryła skrajną temperaturę poza bezpiecznym zakresem (18–30°C). "
                    "Sprawdź termostat grzałki!"
                ),
                confidence=0.99,
            )

    if payload.sensorType == "phProbe" and (payload.value < 5.5 or payload.value > 8.6):
        return VideoEventLog(
            id=f"evt_ph_{uuid.uuid4().hex[:10]}",
            aquariumId=payload.tankId,
            timestamp=now,
            eventType="behaviorAnomaly",
            severity="warning",
            titlePl=f"Skok pH z sondy IoT: {payload.value:.2f}",
            summaryPl="Sprawdź dozowanie CO₂ oraz wykonaj kalibrację elektrody pH w buforach 4.0 i 7.0.",
            confidence=0.95,
        )

    return None


def build_event_from_vision(
    aquarium_id: str,
    result: VisionAnalyzeResponse,
) -> VideoEventLog | None:
    """Converts high-priority vision detections into persisted VideoEventLog alerts for WebSocket push."""
    now = datetime.now(timezone.utc)

    sick = [d for d in result.detections if d.diseaseFlag != "none" and d.diseaseConfidence >= 0.65]
    if sick:
        top = sick[0]
        return VideoEventLog(
            id=f"evt_dis_{uuid.uuid4().hex[:10]}",
            aquariumId=aquarium_id,
            timestamp=now,
            eventType="diseaseSuspected",
            severity="critical",
            titlePl=f"Wykryto chorobę na wideo (Backend AI): {top.diseaseFlag} • {int(top.diseaseConfidence * 100)}%",
            summaryPl=(
                f"Worker 24/7 wykrył objawy chorobowe u gatunku {top.speciesNamePl} (tor {top.trackId}). "
                "Otwórz Doradcę AI, aby wygenerować plan leczenia."
            ),
            confidence=top.diseaseConfidence,
            detections=sick,
        )

    gasping = [d for d in result.detections if d.behaviorTag == "surfaceGasping"]
    if gasping:
        return VideoEventLog(
            id=f"evt_hyp_{uuid.uuid4().hex[:10]}",
            aquariumId=aquarium_id,
            timestamp=now,
            eventType="behaviorAnomaly",
            severity="critical",
            titlePl="Przyducha wykryta przez Worker 24/7 (pływanie przy tafli)",
            summaryPl="Ryby pływają tuż pod powierzchnią wody. Natychmiast zwiększ napowietrzanie i sprawdź CO₂!",
            confidence=gasping[0].behaviorConfidence,
            detections=gasping,
        )

    if result.autoDiscoveredSpeciesId and result.autoDiscoveredSpeciesNamePl:
        return VideoEventLog(
            id=f"evt_sp_{uuid.uuid4().hex[:10]}",
            aquariumId=aquarium_id,
            timestamp=now,
            eventType="speciesDiscovered",
            severity="info",
            titlePl=(
                f"Wykryto nowy gatunek: {result.autoDiscoveredSpeciesNamePl} "
                f"({result.autoDiscoveredCount} szt.)"
            ),
            summaryPl="Serwerowa analiza wideo rozpoznała ryby spoza obecnej listy obsady zbiornika.",
            confidence=0.94,
            detections=result.detections,
        )

    return None
