# Posejdon documentation

Posejdon is an early-stage hackathon exploration of an AI assistant for fish
tank owners. These documents capture product opportunities and user needs to
support team discussion; they are not a committed roadmap or implementation
specification.

## Product discovery

- [Feature opportunities](product/feature-opportunities.md): possible
  capabilities and value propositions, grouped by user need.
- [User stories](product/user-stories.md): one refined monitoring story and
  additional stories for other users and situations.

## How to use these documents

Use the feature opportunities to compare potential value, feasibility, and
risks, then use the stories to discuss which user outcome deserves priority.
Before treating an idea as a requirement, validate it with target users and
record the decision, relevant assumptions, and any safety constraints.
Implementation-specific setup and decisions can be documented here as the
project grows.

## Hackathon prototype status (vertical slice MVP)

The current prototype (`feat/posejdon-app`) explores the six user stories across
a Flutter mobile client (`lib/`) and a FastAPI backend (`backend/`):

- **Freshwater & marine support (Stories 1, 5):** Multi-tank workspace with
  per-tank closer-monitoring priority (`closerMonitoringEnabled`), including a
  starter saltwater reef profile (`Rafa Morska 180L`) with salinity tracking
  (`33.0–35.5 ppt`).
- **Grounded LLM & Vision AI integration (Stories 1, 2, 3):**
  - Default LLM/VLM provider is **Google Gemini 2.5 Flash** via the official
    OpenAI-compatible endpoint (`AQUASENSE_GEMINI_API_KEY` or `GEMINI_API_KEY`),
    also compatible with OpenAI, Groq, or local Ollama via
    `AQUASENSE_LLM_ENDPOINT_URL` and `AQUASENSE_LLM_MODEL`.
  - `POST /api/v1/vision/analyze` — multimodal camera frame analysis (Story 1)
    with evidence summaries and explicit uncertainty limits.
  - `POST /api/v1/llm/setup-assistant` — natural-language beginner setup
    interpretation with reviewable assumptions and unknowns (Story 2).
  - `POST /api/v1/llm/explain-water` — tank-contextual water reading
    interpretation grounded in recorded readings, timestamps, and staleness
    flags (Story 3).
  - When offline or without an API key, all three flows fall back transparently
    to deterministic local logic and clearly label which engine produced the
    output.
- **Routine care & monitoring honesty (Stories 4, 5, 6):** Editable/snoozable
  per-tank care reminders, explicit stale/unmonitored status (never implying
  health without current data), and separate device/connectivity outage banners
  with acknowledgement and reconnect tracking.

### Known prototype limitations & safety boundaries

- **Decision support only:** Visual observations and LLM explanations are
  uncertain decision support, never a diagnosis or substitute for a qualified
  aquatic veterinarian. Posejdon does not prescribe medication or chemical
  dosing based on camera analysis or single readings.
- **Validation limits:** Live Gemini API calls require setting
  `GEMINI_API_KEY` (or `AQUASENSE_GEMINI_API_KEY`) on the backend host; automated
  CI tests validate the HTTP contract and JSON parsing using mocked LLM
  responses alongside deterministic fallbacks.

