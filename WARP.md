# WARP.md

This file provides guidance to WARP (warp.dev) when working with code in this repository.

## Current state (Dec 2025)
This repository contains:
- A **Flutter (Dart) prototype app** under `apps/web/`.
- Product/architecture docs under `docs/`.
- A placeholder for a future backend/service layer under `apps/api/`.

There is currently no separate backend runtime/framework selected yet; the demo is intended to work offline-first from the Flutter app.

## Where to start reading
- `README.md`: project goals + repo layout.
- `docs/requirements.md`: the prototype feature list and constraints.
- `docs/architecture.md`: the intended “big picture” system design.
- `apps/web/README.md` and `apps/api/README.md`: placeholders describing expected responsibilities and potential stack choices.

## Development commands
Run these from `apps/web/`:
- Install deps: `flutter pub get`
- Run (web): `flutter run -d chrome`
- Run (macOS desktop): `flutter run -d macos`
- Build (web): `flutter build web`
- Lint/analyze: `dart analyze` (preferred; `flutter analyze` may crash on some installs)
- Format: `dart format .`
- Test: `flutter test`
- Run a single test file: `flutter test test/scheduler_test.dart`

AI provider selection (optional) uses a compile-time define:
- Default: `AI_PROVIDER=mock`
- Example: `flutter run -d chrome --dart-define=AI_PROVIDER=mock`

`apps/api/` is still a placeholder; if/when a backend stack is introduced, put the canonical commands in `apps/api/README.md`.

## Repository structure (high level)
- `apps/web/`: Flutter app (med list, daily schedule, safety warnings, export).
- `apps/api/`: placeholder for a future service layer (if needed).
- `docs/`: requirements + architecture notes (source of truth for scope).

## Intended architecture (from `docs/architecture.md`)
The design is oriented around a demoable, offline-first prototype:
- **Flutter app (UI)**: manages the medication list and displays schedule/reminders/warnings.
- **API/service layer (optional)**: could hold medication data and contain scheduling + safety logic later, but the current prototype runs these checks locally.
- **AI provider (optional)**: used only for non-critical UX enhancements (summaries, plain-language explanations, suggested questions).

### AI integration strategy
AI is explicitly optional and should be isolated behind an interface:
- Define an `AiClient` interface.
- Default to a deterministic `MockAiClient` so demos work without network access.
- If an external provider is added later (e.g., Qwen/DashScope), introduce it as a drop-in implementation (e.g., `QwenAiClient`) without changing core scheduling/safety logic.

## Configuration / environment
- Use `.env` for local configuration; start from `.env.example`.
- `AI_PROVIDER=mock` is the default behavior.
- If a real provider is added later, keys are intended to be provided via environment variables (example in `.env.example`: `DASHSCOPE_API_KEY`).
