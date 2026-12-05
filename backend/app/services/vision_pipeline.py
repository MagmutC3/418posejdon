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
    Production Multimodal Vision LLM adapter (Gemini 2.5 Flash / OpenAI-compatible JSON endpoint).
    Enforces Posejdon Story 1 & AGENTS.md safety guardrails: describes visible observations,
    communicates uncertainty, distinguishes possibility from diagnosis, NEVER prescribes
    medication or dosing, and falls back cleanly to HeuristicVisionPipeline if offline.
    """

    def __init__(
        self,
        settings: Settings,
        fallback: HeuristicVisionPipeline,
        http_client: httpx.AsyncClient | None = None,
    ) -> None:
        self._settings = settings
        self._fallback = fallback
        self._http_client = http_client

    async def analyze(self, request: VisionAnalyzeRequest) -> VisionAnalyzeResponse:
        endpoint = self._settings.effective_vlm_endpoint_url
        api_key = self._settings.effective_vlm_api_key
        if not endpoint or not api_key:
            return await self._fallback.analyze(request)

        system_prompt = (
            "You are Posejdon, an honest aquarium visual-observation assistant (NOT a veterinarian). "
            "Analyze the aquarium image and return strict JSON with keys: "
            "'detections' (list matching VideoFrameDetection schema with Polish speciesNamePl), "
            "'autoDiscoveredSpeciesId' (nullable str), 'autoDiscoveredSpeciesNamePl' (nullable str), "
            "'autoDiscoveredCount' (int), 'evidenceSummaryPl' (concise Polish description of visible observations), "
            "and 'uncertaintyNotePl' (Polish note stating uncertainty and limits of camera footage). "
            "STRICT SAFETY RULES: "
            "1. Present any health concern strictly as an uncertain possibility to verify in person, NEVER a diagnosis. "
            "2. NEVER recommend or prescribe medications, chemicals, or dosing. Suggest checking water parameters "
            "and consulting a qualified aquatic veterinarian instead. "
            "3. If lighting, blur, reflection, or occlusion make assessment unreliable, state that evidence is insufficient "
            "and keep diseaseFlag='none' with low confidence rather than claiming the fish are healthy."
        )
        is_vertex_express = api_key.startswith("AQ.")
        user_text = (
            f"Aquarium ID: {request.aquariumId}. "
            f"Known species IDs: {request.knownSpeciesIds}. "
            "Return strict JSON only."
        )
        if is_vertex_express:
            target_url = self._settings.vertex_express_url(self._settings.vlm_model)
            headers: dict[str, str] = {"Content-Type": "application/json"}
            params: dict[str, str] | None = {"key": api_key}
            parts: list[dict] = [{"text": user_text}]
            if request.imageBase64:
                parts.append(
                    {
                        "inlineData": {
                            "mimeType": "image/jpeg",
                            "data": request.imageBase64,
                        }
                    }
                )
            payload = {
                "systemInstruction": {"parts": [{"text": system_prompt}]},
                "contents": [{"role": "user", "parts": parts}],
                "generationConfig": {
                    "temperature": 0.2,
                    "responseMimeType": "application/json",
                },
            }
        else:
            target_url = endpoint
            headers = {"Authorization": f"Bearer {api_key}"}
            params = None
            payload = {
                "model": self._settings.vlm_model,
                "temperature": 0.2,
                "response_format": {"type": "json_object"},
                "messages": [
                    {"role": "system", "content": system_prompt},
                    {
                        "role": "user",
                        "content": [
                            {"type": "text", "text": user_text},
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
            if self._http_client is not None:
                resp = await self._http_client.post(
                    target_url,
                    headers=headers,
                    params=params,
                    json=payload,
                )
            else:
                async with httpx.AsyncClient(timeout=15.0) as client:
                    resp = await client.post(
                        target_url,
                        headers=headers,
                        params=params,
                        json=payload,
                    )
            resp.raise_for_status()
            body = resp.json()
            if is_vertex_express:
                content = body["candidates"][0]["content"]["parts"][0]["text"]
            else:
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
                engineName=f"Vision LLM ({self._settings.vlm_model})",
                evidenceSummaryPl=str(parsed.get("evidenceSummaryPl", "")),
                uncertaintyNotePl=str(
                    parsed.get(
                        "uncertaintyNotePl",
                        "Obserwacja wizualna nie zastępuje diagnozy weterynaryjnej; Posejdon nie przepisuje leków.",
                    )
                ),
            )
        except Exception:
            return await self._fallback.analyze(request)


def build_vision_pipeline(
    settings: Settings,
    http_client: httpx.AsyncClient | None = None,
) -> VisionPipeline:
    heuristic = HeuristicVisionPipeline()
    if settings.vision_provider == "vlm_http" or (
        settings.vision_provider == "auto" and bool(settings.effective_vlm_api_key)
    ):
        return HttpVlmVisionPipeline(
            settings,
            fallback=heuristic,
            http_client=http_client,
        )
    return heuristic
