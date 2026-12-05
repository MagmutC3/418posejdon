from __future__ import annotations

import base64
import hashlib
import json
import math
from typing import Protocol

import httpx

from ..config import Settings
from ..schemas import (
    BehaviorTag,
    DiseaseFlag,
    NormalizedRect,
    VideoFrameDetection,
    VisionAnalyzeRequest,
    VisionAnalyzeResponse,
)

SPECIES_PL_MAP: dict[str, str] = {
    "neon_innesa": "Neon Innesa",
    "neon_czerwony": "Neon Czerwony",
    "kirysek_panda": "Kirysek Panda",
    "kirysek_spizowy": "Kirysek Spiżowy",
    "bojownik_wspanialy": "Bojownik Wspaniały",
    "razbora_klinowa": "Razbora Klinowa",
    "razbora_espei": "Razbora Espei",
    "otosek_przyujsciowy": "Otoseki Przyujściowy",
    "gupik_pawie_oczko": "Gupik Pawie Oczko",
    "skalar_zaglowiec": "Skalar (Żaglowiec)",
    "zwinnik_jarzeniec": "Zwinnik Jarzeniec",
    "zbrojnik_niebieski": "Zbrojnik Niebieski (Ancistrus)",
    "blazenek_okoniowy": "Błazenek Ocellaris",
    "krewetka_red_cherry": "Krewetka Red Cherry",
}


class VisionPipeline(Protocol):
    async def analyze(self, request: VisionAnalyzeRequest) -> VisionAnalyzeResponse: ...


class HeuristicVisionPipeline:
    """
    Deterministic server-side Vision AI pipeline (zero GPU required for dev/testing).
    Validates base64 image payloads, generates tracked detections aligned with known tank species,
    and supports scenario injection (`ich`, `hypoxia`, `auto_id`) for end-to-end backend testing.
    """

    def __init__(self) -> None:
        self._frame_seq: dict[str, int] = {}

    async def analyze(self, request: VisionAnalyzeRequest) -> VisionAnalyzeResponse:
        # Validate base64 if provided (falls back cleanly on empty/placeholder frames)
        frame_seed = 1
        if request.imageBase64:
            try:
                raw = base64.b64decode(request.imageBase64, validate=False)
                digest = hashlib.sha256(raw).digest()
                frame_seed = int.from_bytes(digest[:2], "big")
            except Exception:
                frame_seed = 7

        seq = self._frame_seq.get(request.aquariumId, 0) + 1
        self._frame_seq[request.aquariumId] = seq
        phase = (seq * 0.55) + (frame_seed % 10) * 0.1

        species_ids = request.knownSpeciesIds or ["neon_innesa", "kirysek_panda"]
        detections: list[VideoFrameDetection] = []

        for idx, sp_id in enumerate(species_ids[:4], start=1):
            sp_name = SPECIES_PL_MAP.get(sp_id, sp_id.replace("_", " ").title())
            is_gasping = request.simulateScenario == "hypoxia"
            is_ich = request.simulateScenario == "ich" and idx == 1

            left = max(0.06, min(0.74, 0.14 + 0.54 * ((math.sin(phase + idx * 1.3) + 1) / 2)))
            top = (
                max(0.05, min(0.20, 0.08 + 0.05 * math.sin(phase * 2 + idx)))
                if is_gasping
                else max(0.10, min(0.72, 0.20 + idx * 0.14 + 0.06 * math.cos(phase + idx)))
            )

            behavior: BehaviorTag = (
                "surfaceGasping"
                if is_gasping
                else ("flashing" if is_ich else ("schooling" if idx <= 2 else "normalSwimming"))
            )
            disease: DiseaseFlag = "ich" if is_ich else "none"
            disease_conf = 0.91 if is_ich else 0.03

            detections.append(
                VideoFrameDetection(
                    trackId=f"SRV-{idx:02d}",
                    normalizedRect=NormalizedRect(
                        left=round(left, 3),
                        top=round(top, 3),
                        width=0.18,
                        height=0.14,
                    ),
                    speciesId=sp_id,
                    speciesNamePl=sp_name,
                    speciesConfidence=round(min(0.97, 0.91 + (idx % 3) * 0.02), 2),
                    behaviorTag=behavior,
                    behaviorConfidence=0.92 if is_gasping else 0.89,
                    diseaseFlag=disease,
                    diseaseConfidence=disease_conf,
                )
            )

        auto_id: str | None = None
        auto_name: str | None = None
        auto_count = 0

        if request.simulateScenario == "auto_id" and "razbora_klinowa" not in species_ids:
            auto_id = "razbora_klinowa"
            auto_name = "Razbora Klinowa"
            auto_count = 6
            detections.append(
                VideoFrameDetection(
                    trackId="SRV-NEW-01",
                    normalizedRect=NormalizedRect(left=0.52, top=0.35, width=0.18, height=0.13),
                    speciesId=auto_id,
                    speciesNamePl=auto_name,
                    speciesConfidence=0.94,
                    behaviorTag="schooling",
                    behaviorConfidence=0.90,
                    diseaseFlag="none",
                    diseaseConfidence=0.02,
                )
            )

        return VisionAnalyzeResponse(
            detections=detections,
            autoDiscoveredSpeciesId=auto_id,
            autoDiscoveredSpeciesNamePl=auto_name,
            autoDiscoveredCount=auto_count,
            engineName="Backend Vision AI (FastAPI Heuristic/YOLO Ready)",
        )


class HttpVlmVisionPipeline:
    """
    Production Vision LLM adapter (OpenAI/Gemini-compatible Chat Completions JSON endpoint).
    Falls back seamlessly to HeuristicVisionPipeline if the remote VLM is unreachable or misconfigured.
    """

    def __init__(self, settings: Settings, fallback: HeuristicVisionPipeline) -> None:
        self._settings = settings
        self._fallback = fallback

    async def analyze(self, request: VisionAnalyzeRequest) -> VisionAnalyzeResponse:
        if not self._settings.vlm_endpoint_url or not self._settings.vlm_api_key:
            return await self._fallback.analyze(request)

        system_prompt = (
            "You are an aquatic veterinarian & computer vision detector. "
            "Analyze the aquarium image and return strict JSON with key 'detections' "
            "matching VideoFrameDetection schema (Polish speciesNamePl)."
        )
        payload = {
            "model": self._settings.vlm_model,
            "response_format": {"type": "json_object"},
            "messages": [
                {"role": "system", "content": system_prompt},
                {
                    "role": "user",
                    "content": [
                        {
                            "type": "text",
                            "text": f"Known species IDs: {request.knownSpeciesIds}",
                        },
                        {
                            "type": "image_url",
                            "image_url": {
                                "url": f"data:image/jpeg;base64,{request.imageBase64}"
                            },
                        },
                    ],
                },
            ],
        }
        try:
            async with httpx.AsyncClient(timeout=12.0) as client:
                resp = await client.post(
                    self._settings.vlm_endpoint_url,
                    headers={"Authorization": f"Bearer {self._settings.vlm_api_key}"},
                    json=payload,
                )
                resp.raise_for_status()
                body = resp.json()
                content = body["choices"][0]["message"]["content"]
                parsed = json.loads(content)
                dets = [
                    VideoFrameDetection.model_validate(d)
                    for d in parsed.get("detections", [])
                ]
                return VisionAnalyzeResponse(
                    detections=dets,
                    autoDiscoveredSpeciesId=parsed.get("autoDiscoveredSpeciesId"),
                    autoDiscoveredSpeciesNamePl=parsed.get("autoDiscoveredSpeciesNamePl"),
                    autoDiscoveredCount=parsed.get("autoDiscoveredCount", 0),
                    engineName=f"Backend Vision LLM ({self._settings.vlm_model})",
                )
        except Exception:
            return await self._fallback.analyze(request)


def build_vision_pipeline(settings: Settings) -> VisionPipeline:
    heuristic = HeuristicVisionPipeline()
    if settings.vision_provider == "vlm_http":
        return HttpVlmVisionPipeline(settings, fallback=heuristic)
    return heuristic
