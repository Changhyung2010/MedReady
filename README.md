# MedReady
MedReady is a prototype project focused on medication readiness: reminders, refill planning, and safety checks.

## Goals
- Help users keep an accurate medication schedule
- Reduce missed doses and unsafe combinations (prototype / simulated)
- Keep AI features optional via a mockable interface

## Repo layout
- `apps/web/` – Flutter (Dart) prototype app
- `apps/api/` – placeholder for a future backend/service layer (optional)
- `docs/` – architecture + product notes

## AI / Qwen note
This repo is designed so any AI integration is optional.
- Use a **mock** AI provider for demos.
- Never commit API keys. Use `.env` locally and keep secrets out of git.
