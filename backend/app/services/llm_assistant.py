from __future__ import annotations

import json
import re

import httpx

from ..config import Settings
from ..schemas import (
    SetupAssistantRequest,
    SetupAssistantResponse,
    SetupCheckItem,
    WaterExplainRequest,
    WaterExplainResponse,
)

SETUP_DISCLAIMER_PL = (
    "Ważne: Ta lista i wskazówki pomagają uniknąć typowych błędów początkujących, "
    "ale nie gwarantują bezpiecznego ani bezproblemowego akwarium. Każdy zbiornik "
    "dojrzewa indywidualnie i wymaga własnej weryfikacji parametrów przed wpuszczeniem zwierząt."
)

WATER_DISCLAIMER_PL = (
    "Ważne: Ta interpretacja to niepewne wsparcie decyzji, a nie diagnoza weterynaryjna. "
    "Pojedynczy pomiar (szczególnie z paska lub przeterminowanego testu) nie przesądza o przyczynie; "
    "w razie wątpliwości powtórz test lub skonsultuj się ze specjalistą (ichtiopatologiem)."
)


class LlmAssistantService:
    """
    Grounded LLM Assistant for Posejdon hackathon MVP:
    - Story 2 (Maya): Natural-language beginner setup interpreter (Structured JSON)
    - Story 3 (Sam): Context-aware water reading interpreter grounded in exact tank readings

    Defaults to Google Gemini 2.5 Flash via the official OpenAI-compatible Chat Completions endpoint
    (`https://generativelanguage.googleapis.com/v1beta/openai/chat/completions`), and works out of the box
    with OpenAI (`gpt-4o-mini`), Groq, or local Ollama by changing `AQUASENSE_LLM_ENDPOINT_URL` & `AQUASENSE_LLM_MODEL`.
    Falls back cleanly to deterministic safe guidance when no API key is configured.
    """

    def __init__(
        self,
        settings: Settings,
        http_client: httpx.AsyncClient | None = None,
    ) -> None:
        self._settings = settings
        self._http_client = http_client

    async def _call_json_llm(self, system_prompt: str, user_prompt: str) -> dict | None:
        endpoint = self._settings.effective_llm_endpoint_url
        api_key = self._settings.effective_llm_api_key
        if not endpoint or not api_key:
            return None

        is_vertex_express = api_key.startswith("AQ.")
        if is_vertex_express:
            target_url = self._settings.vertex_express_url(self._settings.llm_model)
            headers: dict[str, str] = {"Content-Type": "application/json"}
            params: dict[str, str] | None = {"key": api_key}
            payload = {
                "systemInstruction": {"parts": [{"text": system_prompt}]},
                "contents": [{"role": "user", "parts": [{"text": user_prompt}]}],
                "generationConfig": {
                    "temperature": 0.25,
                    "responseMimeType": "application/json",
                },
            }
        else:
            target_url = endpoint
            headers = {"Authorization": f"Bearer {api_key}"}
            params = None
            payload = {
                "model": self._settings.llm_model,
                "temperature": 0.25,
                "response_format": {"type": "json_object"},
                "messages": [
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": user_prompt},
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
                async with httpx.AsyncClient(timeout=20.0) as client:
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
            return json.loads(content)
        except Exception:
            return None

    # -------------------------------------------------------------------------
    # Story 2 (Maya): Beginner Setup Assistant
    # -------------------------------------------------------------------------

    async def interpret_setup(
        self, request: SetupAssistantRequest
    ) -> SetupAssistantResponse:
        species_catalog_brief = [
            {
                "id": s.id,
                "polishName": s.polishName,
                "waterType": s.waterType,
                "minTankLiters": s.minTankLiters,
            }
            for s in request.availableSpecies[:40]
        ]

        system_prompt = (
            "Jesteś Posejdon — uczciwym, ostrożnym asystentem akwarystycznym pomagającym początkującym (Story 2). "
            "Przeanalizuj potoczny polski opis planowanego akwarium i zwróć WYŁĄCZNIE poprawny obiekt JSON o kluczach: "
            "inferredNamePl (str), inferredVolumeLiters (float, np. 60.0), volumeWasGuessed (bool), "
            "inferredTankType (jedna z: freshwater, planted, biotope, marine, shrimp, quarantine), "
            "inferredWaterSource (jedna z: tap, roRemineralized, mixed), "
            "matchedSpeciesIds (lista ID z podanego katalogu), "
            "importantUnknownsPl (lista brakujących istotnych informacji po polsku), "
            "checksWithReasons (lista obiektów {titlePl, whyItMattersPl, isTankSpecific}), "
            "furtherResearchNotesPl (lista tematów zgodności/wymagań wymagających doczytania), "
            "honestDisclaimerPl (zastrzeżenie, że lista nie gwarantuje bezproblemowego akwarium). "
            "ZASADY BEZPIECZEŃSTWA: "
            "1. Oddzielaj porady ogólne (isTankSpecific: false) od porad zależnych od tego konkretnego zbiornika (isTankSpecific: true). "
            "2. Zawsze tłumacz DLACZEGO każda kontrola ma znaczenie (szczególnie cykl azotowy, kwarantanna, zasolenie dla morskich). "
            "3. Nie przepisuj leków ani dawek chemicznych; nie sugeruj, że lista kontrolna gwarantuje sukces."
        )
        user_prompt = json.dumps(
            {
                "userDescriptionPl": request.userDescriptionPl,
                "availableSpeciesCatalog": species_catalog_brief,
            },
            ensure_ascii=False,
        )

        parsed = await self._call_json_llm(system_prompt, user_prompt)
        if parsed is not None:
            try:
                valid_ids = {s.id for s in request.availableSpecies}
                matched_ids = [
                    sid
                    for sid in parsed.get("matchedSpeciesIds", [])
                    if isinstance(sid, str) and (not valid_ids or sid in valid_ids)
                ]
                checks = [
                    SetupCheckItem.model_validate(item)
                    for item in parsed.get("checksWithReasons", [])
                    if isinstance(item, dict)
                ]
                tank_type = parsed.get("inferredTankType", "freshwater")
                if tank_type not in {
                    "freshwater",
                    "planted",
                    "biotope",
                    "marine",
                    "shrimp",
                    "quarantine",
                }:
                    tank_type = "freshwater"
                water_source = parsed.get("inferredWaterSource", "tap")
                if water_source not in {"tap", "roRemineralized", "mixed"}:
                    water_source = "tap"

                return SetupAssistantResponse(
                    inferredNamePl=str(
                        parsed.get("inferredNamePl") or "Planowane akwarium"
                    ),
                    inferredVolumeLiters=max(
                        10.0,
                        min(
                            2000.0,
                            float(parsed.get("inferredVolumeLiters") or 60.0),
                        ),
                    ),
                    volumeWasGuessed=bool(parsed.get("volumeWasGuessed", False)),
                    inferredTankType=tank_type,
                    inferredWaterSource=water_source,
                    matchedSpeciesIds=matched_ids,
                    importantUnknownsPl=[
                        str(x) for x in parsed.get("importantUnknownsPl", [])
                    ],
                    checksWithReasons=checks
                    or self._default_setup_checks(tank_type == "marine"),
                    furtherResearchNotesPl=[
                        str(x) for x in parsed.get("furtherResearchNotesPl", [])
                    ],
                    honestDisclaimerPl=str(
                        parsed.get("honestDisclaimerPl") or SETUP_DISCLAIMER_PL
                    ),
                    providerUsed=f"LLM ({self._settings.llm_model})",
                )
            except Exception:
                pass

        return self._fallback_interpret_setup(request)

    def _fallback_interpret_setup(
        self, request: SetupAssistantRequest
    ) -> SetupAssistantResponse:
        lower = request.userDescriptionPl.lower()
        vol_match = re.search(r"(\d{2,4})\s*(l\b|litr)", lower)
        volume = float(vol_match.group(1)) if vol_match else 60.0
        volume_guessed = vol_match is None

        if any(k in lower for k in ("morsk", "rafow", "słon", "błazen")):
            tank_type = "marine"
        elif "krewetkarium" in lower:
            tank_type = "shrimp"
        elif any(k in lower for k in ("roślin", "co2")):
            tank_type = "planted"
        elif any(k in lower for k in ("biotop", "amazon")):
            tank_type = "biotope"
        else:
            tank_type = "freshwater"

        if any(k in lower for k in ("ro", "osmo")):
            water_source = "roRemineralized"
        elif "mieszan" in lower:
            water_source = "mixed"
        else:
            water_source = "tap"

        matched_ids: list[str] = []
        for s in request.availableSpecies:
            first_word = s.polishName.lower().split()[0]
            stem = first_word[:5] if len(first_word) >= 5 else first_word
            if stem and stem in lower:
                matched_ids.append(s.id)

        unknowns: list[str] = []
        if volume_guessed:
            unknowns.append(
                "Nie podano dokładnego litrażu — przyjęto wstępnie 60 L (popraw przed zapisem)."
            )
        if not any(k in lower for k in ("kran", "ro", "osmo", "wod")):
            unknowns.append(
                "Brak informacji o źródle i twardości wody (kranowa vs RO z mineralizatorem / solą)."
            )
        if not any(k in lower for k in ("filtr", "grzałk")):
            unknowns.append(
                "Nie wskazano planowanej filtracji ani ogrzewania — są kluczowe przed startem cyklu azotowego."
            )

        research_notes: list[str] = []
        if tank_type == "marine":
            research_notes.append(
                "Akwarium morskie wymaga stabilnego zasolenia (33–35 ppt), wody RODI i dojrzewania skały przed obsadą."
            )
        if not matched_ids:
            research_notes.append(
                "Nie rozpoznano konkretnych gatunków — zweryfikuj minimalny litraż i parametry dla planowanych ryb."
            )

        return SetupAssistantResponse(
            inferredNamePl=(
                f"Rafa Morska {round(volume)}L"
                if tank_type == "marine"
                else f"Planowane Akwarium {round(volume)}L"
            ),
            inferredVolumeLiters=volume,
            volumeWasGuessed=volume_guessed,
            inferredTankType=tank_type,
            inferredWaterSource=water_source,
            matchedSpeciesIds=matched_ids,
            importantUnknownsPl=unknowns,
            checksWithReasons=self._default_setup_checks(tank_type == "marine"),
            furtherResearchNotesPl=research_notes,
            honestDisclaimerPl=SETUP_DISCLAIMER_PL,
            providerUsed="Lokalny parser regułowy (brak klucza LLM)",
        )

    @staticmethod
    def _default_setup_checks(is_marine: bool) -> list[SetupCheckItem]:
        checks = [
            SetupCheckItem(
                titlePl="Zamknięcie cyklu azotowego przed wpuszczeniem zwierząt",
                whyItMattersPl=(
                    "Świeży zbiornik nie ma jeszcze bakterii nitryfikacyjnych — NH₃ i NO₂⁻ mogą szybko stać się toksyczne."
                ),
                isTankSpecific=False,
            ),
            SetupCheckItem(
                titlePl="Testy kropelkowe NH₃, NO₂⁻, NO₃⁻ i pH przed startem",
                whyItMattersPl=(
                    "Pozwalają realnie zweryfikować gotowość wody zamiast zgadywać na podstawie upływu dni."
                ),
                isTankSpecific=False,
            ),
        ]
        if is_marine:
            checks.append(
                SetupCheckItem(
                    titlePl="Kontrola zasolenia refraktometrem (33–35 ppt) i dolewka RODI",
                    whyItMattersPl=(
                        "Specyficzne dla zbiornika morskiego: parowanie podnosi zasolenie i stresuje ryby oraz bezkręgowce."
                    ),
                    isTankSpecific=True,
                )
            )
        else:
            checks.append(
                SetupCheckItem(
                    titlePl="Sprawdzenie parametrów wody kranowej (pH, GH, KH)",
                    whyItMattersPl=(
                        "Specyficzne dla Twojego zbiornika: ułatwia dobór gatunków bez ciągłego korygowania chemii wody."
                    ),
                    isTankSpecific=True,
                )
            )
        return checks

    # -------------------------------------------------------------------------
    # Story 3 (Sam): Context-Aware Water Reading Interpreter
    # -------------------------------------------------------------------------

    async def explain_water(
        self, request: WaterExplainRequest
    ) -> WaterExplainResponse:
        system_prompt = (
            "Jesteś Posejdon — ostrożnym asystentem interpretującym pomiary wody w akwarium (Story 3). "
            "Na podstawie WYŁĄCZNIE dostarczonych danych zbiornika i historii pomiarów zwróć poprawny JSON o kluczach: "
            "summaryPl (zwięzłe, ostrożne wyjaśnienie po polsku odnoszące się do konkretnych liczb i trendów), "
            "dataBasisUsedPl (lista konkretnych wartości, jednostek, czasów pomiaru i danych zbiornika użytych w ocenie), "
            "staleOrMissingContextPl (lista nieaktualnych danych lub brakującego kontekstu), "
            "cautiousNextStepsPl (ostrożne kolejne kroki weryfikacyjne — np. powtórzenie testu, sprawdzenie jednostek, obserwacja ryb), "
            "uncertaintyDisclaimerPl (jasne zastrzeżenie niepewności i granic analizy). "
            "ZASADY BEZPIECZEŃSTWA: "
            "1. Nigdy nie wyciągaj pewnej, pojedynczej przyczyny na podstawie jednego odczytu (testy mogą być niedokładne lub błędnie odczytane). "
            "2. Wyraźnie zaznaczaj przestarzałe pomiary i brakujący kontekst. "
            "3. Nie stawiaj diagnoz weterynaryjnych ani nie przepisuj leków/dawek chemicznych."
        )
        user_prompt = request.model_dump_json()

        parsed = await self._call_json_llm(system_prompt, user_prompt)
        if parsed is not None:
            try:
                return WaterExplainResponse(
                    summaryPl=str(parsed.get("summaryPl", "")),
                    dataBasisUsedPl=[
                        str(x) for x in parsed.get("dataBasisUsedPl", [])
                    ],
                    staleOrMissingContextPl=[
                        str(x) for x in parsed.get("staleOrMissingContextPl", [])
                    ],
                    cautiousNextStepsPl=[
                        str(x) for x in parsed.get("cautiousNextStepsPl", [])
                    ],
                    uncertaintyDisclaimerPl=str(
                        parsed.get("uncertaintyDisclaimerPl") or WATER_DISCLAIMER_PL
                    ),
                    providerUsed=f"LLM ({self._settings.llm_model})",
                )
            except Exception:
                pass

        return self._fallback_explain_water(request)

    def _fallback_explain_water(
        self, request: WaterExplainRequest
    ) -> WaterExplainResponse:
        basis: list[str] = [
            f"Zbiornik: {request.tankName} ({request.tankType}, {round(request.volumeLiters)} L)",
        ]
        if request.speciesNamesPl:
            basis.append(f"Obsada: {', '.join(request.speciesNamesPl[:6])}")

        stale_missing = list(request.missingContextPl)
        if request.isStale and request.freshnessLabelPl:
            stale_missing.insert(0, f"Świeżość danych: {request.freshnessLabelPl}")

        if not request.recentReadings:
            return WaterExplainResponse(
                summaryPl=(
                    "Brak zapisanych pomiarów wody dla tego zbiornika — nie można ocenić bieżącego stanu ani trendu."
                ),
                dataBasisUsedPl=basis,
                staleOrMissingContextPl=stale_missing
                or ["Brak pomiarów wody do porównania."],
                cautiousNextStepsPl=[
                    "Wykonaj podstawowy zestaw pomiarów (temperatura, pH, NH₃, NO₂⁻, NO₃⁻"
                    + (", zasolenie ppt" if request.tankType == "marine" else "")
                    + ") i zapisz je z dokładnym czasem.",
                ],
                uncertaintyDisclaimerPl=WATER_DISCLAIMER_PL,
                providerUsed="Lokalny silnik regułowy (brak klucza LLM)",
            )

        latest = request.recentReadings[-1]
        prev = request.recentReadings[-2] if len(request.recentReadings) >= 2 else None
        is_marine = request.tankType == "marine"

        basis.append(
            f"Ostatni pomiar ({latest.source}, {latest.recordedAt.strftime('%d.%m %H:%M')}): "
            f"Temp {latest.tempC:.1f}°C, pH {latest.ph:.1f}, NH₃ {latest.nh3MgL:.2f} mg/L, "
            f"NO₂⁻ {latest.no2MgL:.2f} mg/L, NO₃⁻ {latest.no3MgL:.0f} mg/L"
            + (f", Zasolenie {latest.salinityPpt:.1f} ppt" if is_marine else "")
        )

        concerns: list[str] = []
        if latest.nh3MgL > 0.02:
            concerns.append(f"podwyższony amoniak NH₃ ({latest.nh3MgL:.2f} mg/L)")
        if latest.no2MgL > 0.05:
            concerns.append(f"wykrywalne azotyny NO₂⁻ ({latest.no2MgL:.2f} mg/L)")
        if latest.no3MgL > 30:
            concerns.append(f"podwyższone azotany NO₃⁻ ({latest.no3MgL:.0f} mg/L)")
        if is_marine and not (33.0 <= latest.salinityPpt <= 35.5):
            concerns.append(
                f"zasolenie poza typowym zakresem rafowym 33.0–35.5 ppt ({latest.salinityPpt:.1f} ppt)"
            )

        trend_note = ""
        if prev is not None:
            no3_diff = latest.no3MgL - prev.no3MgL
            if abs(no3_diff) >= 5:
                direction = "wzrosło" if no3_diff > 0 else "spadło"
                trend_note = f" Względem poprzedniego odczytu NO₃⁻ {direction} o {abs(no3_diff):.0f} mg/L."
        else:
            stale_missing.append(
                "Tylko 1 zapisany pomiar — brak historii do oceny kierunku zmian w czasie."
            )

        if concerns:
            summary = (
                f"W ostatnim odczycie uwagę zwraca: {', '.join(concerns)}.{trend_note} "
                "Pojedynczy wynik nie przesądza jeszcze o jednej przyczynie — warto zweryfikować pomiar oraz kontekst ostatnich zmian w zbiorniku."
            )
        else:
            summary = (
                f"Zapisane wartości w ostatnim pomiarze mieszczą się w typowych granicach bezpieczeństwa dla {request.tankName}.{trend_note} "
                + (
                    "Uwaga: pomiar jest nieaktualny, więc nie potwierdza obecnego stanu wody."
                    if request.isStale
                    else "Pamiętaj o regularnym powtarzaniu testów, aby wychwytywać stopniowe trendy."
                )
            )

        steps = [
            "Jeśli wynik budzi niepokój, powtórz pomiar (sprawdź jednostki, kalibrację sondy/refraktometru i termin ważności odczynników).",
            "Porównaj odczyt z aktualnym zachowaniem ryb i ostatnimi zdarzeniami w dzienniku (podmiana, karmienie, czyszczenie filtra).",
        ]
        if is_marine:
            steps.append(
                "W zbiorniku morskim sprawdź automatyczną dolewkę (ATO) i zmierz zasolenie skalibrowanym refraktometrem."
            )

        return WaterExplainResponse(
            summaryPl=summary,
            dataBasisUsedPl=basis,
            staleOrMissingContextPl=stale_missing,
            cautiousNextStepsPl=steps,
            uncertaintyDisclaimerPl=WATER_DISCLAIMER_PL,
            providerUsed="Lokalny silnik regułowy (brak klucza LLM)",
        )
