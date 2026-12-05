from __future__ import annotations

import asyncio
import base64
import shutil
from dataclasses import dataclass
from typing import Literal

CaptureMode = Literal["ffmpeg_rtp_rtsp", "opencv_capture", "simulated_fallback"]


@dataclass(frozen=True)
class CapturedFrame:
    jpeg_bytes: bytes | None
    capture_mode: CaptureMode
    error: str | None = None

    @property
    def base64_jpeg(self) -> str:
        if not self.jpeg_bytes:
            return ""
        return base64.b64encode(self.jpeg_bytes).decode("ascii")


class StreamFrameCapturer:
    """
    Universal single-frame capturer for live RTP (`rtp://...`, `.sdp`), RTSP (`rtsp://...`),
    and UDP (`udp://...`) aquarium camera streams.

    Strategy:
    1. Prefer `ffmpeg` subprocess (handles raw RTP + SDP whitelisting and RTSP over TCP cleanly with hard timeout).
    2. Fall back to OpenCV (`cv2.VideoCapture`) if installed and `ffmpeg` is absent.
    3. Fall back cleanly to `simulated_fallback` when offline or when no stream URL is configured.
    """

    def __init__(
        self,
        ffmpeg_binary: str | None = None,
        timeout_seconds: float = 6.0,
    ) -> None:
        self._ffmpeg = ffmpeg_binary if ffmpeg_binary is not None else shutil.which("ffmpeg")
        self._timeout = timeout_seconds

    @staticmethod
    def is_rtp_stream(stream_url: str) -> bool:
        lower = stream_url.strip().lower()
        return (
            lower.startswith("rtp://")
            or lower.startswith("udp://")
            or lower.endswith(".sdp")
        )

    def build_ffmpeg_command(self, stream_url: str) -> list[str]:
        """Builds an FFmpeg command tuned for either RTP/SDP or RTSP single JPEG frame extraction."""
        binary = self._ffmpeg or "ffmpeg"
        cmd = [
            binary,
            "-hide_banner",
            "-loglevel",
            "error",
        ]
        if self.is_rtp_stream(stream_url):
            cmd.extend(["-protocol_whitelist", "file,udp,rtp,tcp"])
        elif stream_url.strip().lower().startswith("rtsp://"):
            cmd.extend(["-rtsp_transport", "tcp"])

        cmd.extend(
            [
                "-i",
                stream_url,
                "-frames:v",
                "1",
                "-q:v",
                "4",
                "-f",
                "image2pipe",
                "-vcodec",
                "mjpeg",
                "pipe:1",
            ]
        )
        return cmd

    async def capture_frame(self, stream_url: str | None) -> CapturedFrame:
        if not stream_url or not stream_url.strip():
            return CapturedFrame(jpeg_bytes=None, capture_mode="simulated_fallback")

        url = stream_url.strip()

        # 1. Try FFmpeg subprocess (supports RTP, SDP, UDP, RTSP)
        if self._ffmpeg:
            try:
                cmd = self.build_ffmpeg_command(url)
                proc = await asyncio.create_subprocess_exec(
                    *cmd,
                    stdout=asyncio.subprocess.PIPE,
                    stderr=asyncio.subprocess.PIPE,
                )
                stdout, stderr = await asyncio.wait_for(
                    proc.communicate(),
                    timeout=self._timeout,
                )
                if proc.returncode == 0 and stdout and stdout.startswith(b"\xff\xd8"):
                    return CapturedFrame(
                        jpeg_bytes=stdout,
                        capture_mode="ffmpeg_rtp_rtsp",
                    )
                err_msg = stderr.decode("utf-8", errors="ignore").strip() or f"ffmpeg exit {proc.returncode}"
                return CapturedFrame(
                    jpeg_bytes=None,
                    capture_mode="simulated_fallback",
                    error=err_msg[:200],
                )
            except asyncio.TimeoutError:
                return CapturedFrame(
                    jpeg_bytes=None,
                    capture_mode="simulated_fallback",
                    error="Timeout odczytu strumienia RTP/RTSP",
                )
            except Exception as exc:
                return CapturedFrame(
                    jpeg_bytes=None,
                    capture_mode="simulated_fallback",
                    error=str(exc)[:200],
                )

        # 2. Optional OpenCV fallback (if opencv-python-headless is installed)
        try:
            import cv2  # type: ignore

            def _read_cv2() -> bytes | None:
                cap = cv2.VideoCapture(url)
                try:
                    ok, frame = cap.read()
                    if not ok or frame is None:
                        return None
                    encoded_ok, buf = cv2.imencode(".jpg", frame)
                    return buf.tobytes() if encoded_ok else None
                finally:
                    cap.release()

            raw = await asyncio.wait_for(
                asyncio.to_thread(_read_cv2),
                timeout=self._timeout,
            )
            if raw:
                return CapturedFrame(jpeg_bytes=raw, capture_mode="opencv_capture")
        except ImportError:
            pass
        except Exception as exc:
            return CapturedFrame(
                jpeg_bytes=None,
                capture_mode="simulated_fallback",
                error=str(exc)[:200],
            )

        return CapturedFrame(
            jpeg_bytes=None,
            capture_mode="simulated_fallback",
            error="Brak zainstalowanego ffmpeg/OpenCV — użyto klatki symulowanej.",
        )
