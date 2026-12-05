from __future__ import annotations

import asyncio
import uuid
from dataclasses import dataclass
from datetime import datetime, timezone

from ..database import BackendRepository
from ..schemas import (
    MonitoringStartRequest,
    MonitoringWorkerStatus,
    SnapshotResponse,
    VideoEventLog,
    VisionAnalyzeRequest,
)
from .advisor_rules import build_event_from_vision
from .fcm_service import GoogleFcmService
from .stream_capture import CaptureMode, StreamFrameCapturer
from .vision_pipeline import VisionPipeline
from .ws_manager import TankWebSocketManager


@dataclass
class _WorkerRecord:
    aquarium_id: str
    stream_url: str | None
    interval_seconds: int
    known_species_ids: list[str]
    started_at: datetime
    frames_analyzed: int = 0
    last_frame_at: datetime | None = None
    capture_mode: CaptureMode = "simulated_fallback"
    last_capture_error: str | None = None
    last_jpeg_base64: str = ""
    task: asyncio.Task[None] | None = None


class RtspMonitoringWorkerManager:
    """
    Headless 24/7 per-tank video monitoring worker manager.
    Captures live JPEG frames from RTP (`rtp://...`, `.sdp`), UDP, or RTSP (`rtsp://...`) streams
    via `StreamFrameCapturer`, runs `VisionPipeline`, saves events to SQLite, pushes over WebSocket,
    and dispatches Google FCM HTTP v1 alerts on warning/critical anomalies.
    """

    def __init__(
        self,
        repo: BackendRepository,
        vision: VisionPipeline,
        ws_manager: TankWebSocketManager,
        fcm_service: GoogleFcmService | None = None,
        capturer: StreamFrameCapturer | None = None,
    ) -> None:
        self._repo = repo
        self._vision = vision
        self._ws = ws_manager
        self._fcm = fcm_service
        self._capturer = capturer or StreamFrameCapturer()
        self._workers: dict[str, _WorkerRecord] = {}

    @property
    def active_count(self) -> int:
        return sum(1 for w in self._workers.values() if w.task and not w.task.done())

    async def start_worker(
        self,
        aquarium_id: str,
        req: MonitoringStartRequest,
    ) -> MonitoringWorkerStatus:
        await self.stop_worker(aquarium_id)
        rec = _WorkerRecord(
            aquarium_id=aquarium_id,
            stream_url=req.effective_stream_url,
            interval_seconds=req.intervalSeconds,
            known_species_ids=req.knownSpeciesIds,
            started_at=datetime.now(timezone.utc),
        )
        rec.task = asyncio.create_task(self._run_loop(rec))
        self._workers[aquarium_id] = rec
        return self._to_status(rec)

    async def stop_worker(self, aquarium_id: str) -> MonitoringWorkerStatus:
        rec = self._workers.pop(aquarium_id, None)
        if rec and rec.task and not rec.task.done():
            rec.task.cancel()
            try:
                await rec.task
            except asyncio.CancelledError:
                pass
        return MonitoringWorkerStatus(
            aquariumId=aquarium_id,
            isRunning=False,
            rtspUrl=rec.stream_url if rec else None,
            streamUrl=rec.stream_url if rec else None,
            intervalSeconds=rec.interval_seconds if rec else 5,
            framesAnalyzed=rec.frames_analyzed if rec else 0,
            startedAt=rec.started_at if rec else None,
            lastFrameAt=rec.last_frame_at if rec else None,
            captureMode=rec.capture_mode if rec else "simulated_fallback",
            lastCaptureError=rec.last_capture_error if rec else None,
        )

    def get_status(self, aquarium_id: str) -> MonitoringWorkerStatus:
        rec = self._workers.get(aquarium_id)
        if rec is None:
            return MonitoringWorkerStatus(
                aquariumId=aquarium_id,
                isRunning=False,
                intervalSeconds=5,
                framesAnalyzed=0,
            )
        return self._to_status(rec)

    def get_latest_snapshot(self, aquarium_id: str) -> SnapshotResponse:
        rec = self._workers.get(aquarium_id)
        if rec is None:
            return SnapshotResponse(
                aquariumId=aquarium_id,
                captureMode="simulated_fallback",
            )
        return SnapshotResponse(
            aquariumId=aquarium_id,
            capturedAt=rec.last_frame_at,
            captureMode=rec.capture_mode,
            imageBase64=rec.last_jpeg_base64,
            lastCaptureError=rec.last_capture_error,
        )

    async def stop_all(self) -> None:
        for tank_id in list(self._workers.keys()):
            await self.stop_worker(tank_id)

    async def _run_loop(self, rec: _WorkerRecord) -> None:
        try:
            while True:
                now = datetime.now(timezone.utc)
                captured = await self._capturer.capture_frame(rec.stream_url)
                rec.capture_mode = captured.capture_mode
                rec.last_capture_error = captured.error
                b64_frame = captured.base64_jpeg
                if b64_frame:
                    rec.last_jpeg_base64 = b64_frame

                result = await self._vision.analyze(
                    VisionAnalyzeRequest(
                        aquariumId=rec.aquarium_id,
                        capturedAt=now,
                        imageBase64=b64_frame,
                        knownSpeciesIds=rec.known_species_ids,
                    )
                )
                rec.frames_analyzed += 1
                rec.last_frame_at = now

                event = build_event_from_vision(rec.aquarium_id, result)
                if event is None and (rec.frames_analyzed == 1 or rec.frames_analyzed % 12 == 0):
                    stream_label = (
                        "RTP"
                        if rec.stream_url and StreamFrameCapturer.is_rtp_stream(rec.stream_url)
                        else ("RTSP" if rec.stream_url else "Symulacja")
                    )
                    event = VideoEventLog(
                        id=f"hb_{uuid.uuid4().hex[:10]}",
                        aquariumId=rec.aquarium_id,
                        timestamp=now,
                        eventType="monitoringHeartbeat",
                        severity="info",
                        titlePl=f"Worker 24/7 ({stream_label}): monitoring aktywny, brak zagrożeń",
                        summaryPl=(
                            f"Przeanalizowano klatkę #{rec.frames_analyzed} "
                            f"(tryb: {rec.capture_mode}, wykryto {len(result.detections)} obiektów)."
                        ),
                        confidence=0.96,
                        detections=result.detections,
                        isReviewed=True,
                    )

                if event is not None:
                    self._repo.save_video_event(event)
                    await self._ws.broadcast_event(event)
                    if self._fcm is not None and event.severity != "info":
                        devices = self._repo.list_device_tokens(rec.aquarium_id)
                        await self._fcm.dispatch_event_alert(event, devices)

                await asyncio.sleep(rec.interval_seconds)
        except asyncio.CancelledError:
            raise

    def _to_status(self, rec: _WorkerRecord) -> MonitoringWorkerStatus:
        if rec.stream_url and StreamFrameCapturer.is_rtp_stream(rec.stream_url):
            mode = "rtp_live"
        elif rec.stream_url:
            mode = "rtsp_live"
        else:
            mode = "simulated_worker"

        return MonitoringWorkerStatus(
            aquariumId=rec.aquarium_id,
            isRunning=bool(rec.task and not rec.task.done()),
            rtspUrl=rec.stream_url,
            streamUrl=rec.stream_url,
            intervalSeconds=rec.interval_seconds,
            framesAnalyzed=rec.frames_analyzed,
            startedAt=rec.started_at,
            lastFrameAt=rec.last_frame_at,
            mode=mode,
            captureMode=rec.capture_mode,
            lastCaptureError=rec.last_capture_error,
        )
