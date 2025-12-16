# MedReady (Flutter app)

This directory contains the MedReady prototype app built with **Dart + Flutter**.

## What’s implemented (prototype)
- Medication list (add/edit/remove)
- Deterministic daily schedule generation (based on “times per day”)
- Prototype safety checks (same-time doses + a small mock interaction list)
- Export/share: generate a text summary and copy it to clipboard
- Optional “AI assist” UX that is **mocked by default** (offline)

## Commands
Run from this directory:

- Install deps:
  - `flutter pub get`
- Run (web):
  - `flutter run -d chrome`
- Run (macOS desktop):
  - `flutter run -d macos`
- Build (web):
  - `flutter build web`
- Lint/analyze:
  - `dart analyze` (preferred)
  - `flutter analyze` (if your Flutter install supports it)
- Format:
  - `dart format .`
- Test:
  - `flutter test`
- Run a single test file:
  - `flutter test test/scheduler_test.dart`

## AI provider (optional)
The app selects an AI provider via a **compile-time** flag.

Default:
- `AI_PROVIDER=mock`

Example:
- `flutter run -d chrome --dart-define=AI_PROVIDER=mock`
