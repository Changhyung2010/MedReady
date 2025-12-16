# MedReady Architecture (draft)

## Principles
- Prototype-first: mock integrations and keep demoable offline
- Secrets never in git; configuration via environment
- AI is optional: provide an interface with a mock implementation

## Components (proposed)
- Web app (UI): medication list, schedule, reminders, safety warnings
- API (service layer): stores medication data, runs schedule logic
- AI provider (optional): summarizes instructions, suggests questions to ask a pharmacist

## AI integration strategy
- Define an `AiClient` interface.
- Default implementation is `MockAiClient` returning deterministic responses.
- Optional `QwenAiClient` can be added later without changing core app logic.

## Non-goals (for challenge prototype)
- No real EHR / EMS integrations
- No production-grade authentication
- No paid API dependency
