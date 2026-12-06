---
name: init-project
description: Onboard onto a repository and generate or update a concise AGENTS.md / CLAUDE.md documenting architecture, commands, and conventions.
---

# Project Onboarding (`/init`)

1. Inspect the repository layout (`tree`, `list_directory`) and key config files (`package.json`, `Cargo.toml`, `pubspec.yaml`, `prisma/schema.prisma`, `.env.example`, CI workflows).
2. Summarize only verified facts:
   - Stack, entry points, and directory layout
   - Exact build, dev, lint, and test commands
   - Core architectural boundaries and data flow
   - Non-obvious gotchas or conventions found in the repo
3. Write or update `AGENTS.md` (or `CLAUDE.md` if the repo already uses it) concisely — no filler, no unverified claims.
