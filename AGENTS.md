# Biblioteca: contributor and agent guide

This file is the source of the workspace rules for every coding agent. `CLAUDE.md` imports it and adds what only Claude Code needs.

## Overview
Workspace containing three independent projects for "The Library" (La Biblioteca), a solo TTRPG journal game.

## Tier: free with donations

- The game is free to play. The only revenue is a voluntary donation link: no ads, no paywall, no tracking.
- **Donations are revenue.** Before the link goes live, the terms of everything the game uses that someone else owns allow it: the game's rules and texts (`docs/La Biblioteca.pdf`), oracle tables, fonts and images. Record each in `docs/third-party.md` with the date. Check the terms before the code.
- **The three repositories are public.** No secrets in tracked files: a committed `.env` file holds development defaults only, and real values live in `.env.local` or in the server's environment. Production must never reuse a committed value.
- Players' accounts and journals are personal data: collect only what the game needs, and publish a privacy note before a public launch.
- **High-risk changes** get a review before their pull request: authentication and the admin panel, anything that reads or writes a player's data, migrations, and the production compose and deployment files.

## Sub-projects

| Directory | Project | Repository | Description |
|-----------|---------|------------|-------------|
| `oracles-api/` | Oracles API | `iribarren/oracles-api` | Symfony 7.2 REST API + EasyAdmin panel |
| `thelibrary/` | The Library | `iribarren/thelibrary` | Vue 3 + Vite frontend SPA |
| `android/` | Android Client | own repo (gitignored by root) | Kotlin + Jetpack Compose native client; core-first MVP in progress (spec: `docs/specs/2026-04-11-android-client.md`) |

Each sub-project has its own git repo, `README.md` and `AGENTS.md`. Refer to those for project-specific instructions.

## Shared Infrastructure
- `compose.yaml` — Docker Compose for development (4 services: backend-nginx, backend-php, frontend, mysql)
- `compose.prod.yaml` — Production overrides
- `docker/` — Nginx and PHP configuration files
- `.env` — Root environment variables (dev defaults)

## Development

```bash
docker compose up -d
docker compose exec backend-php php bin/console doctrine:migrations:migrate --no-interaction
docker compose exec backend-php php bin/console doctrine:fixtures:load --no-interaction
```

| Service | URL |
|---------|-----|
| Frontend (game) | http://localhost:3000 |
| Backend API | http://localhost:8080/api/* |
| Admin panel | http://localhost:8080/admin |

### Checks

```bash
docker compose exec backend-php vendor/bin/phpunit   # oracles-api
cd thelibrary && npm run test                        # Vitest unit and component tests
cd thelibrary && npm run test:e2e                    # Playwright, needs the full stack running
```

## Key Conventions
- All code (variables, functions, comments, DB fields) MUST be in English
- Game-specific terms use these translations: Cuerpo=Body, Mente=Mind, Social=Social, Fase=Phase, Partida=GameSession
- Data management, and persistance must always happen in the backend
- Security is an MVP requirement, not a stretch goal

## Execution Policy
- NEVER run anything in a scratch/temporary directory (e.g. `/tmp/...`), and NEVER execute commands, tests, installs, or tooling outside the project folder.
- All commands MUST run inside the project tree (the workspace or a sub-project), or inside the project's own Docker services (`docker compose exec ...`).
- If a constraint prevents running something in place (e.g. permissions on `node_modules`, an unsuitable container image, a missing dependency, a missing browser), STOP. Do not work around it with a scratch directory or an external location. Instead, report the blocker and propose the alternatives or fixes (e.g. correct file ownership, adjust the Docker image/service, add the dependency, change config) and wait for the user to decide.

## Mandatory Workflow

### New Feature Workflow
When the user requests a new feature or enhancement, ALWAYS follow this sequence:

1. **Specification first**: Define the feature in a spec before any code. The spec is saved in `docs/specs/YYYY-MM-DD-feature-name.md`. Must include: Overview, User Stories, Acceptance Criteria, Out of Scope, Dependencies.
2. **User approval**: Present the spec. Do NOT proceed until the user explicitly approves.
3. **Create feature branch**: `feature/<short-name>` from `master` in the appropriate repo.
4. **Implement**, and write or update the tests that cover the change. Substantial work is tracked in `odd/tasks/<feature>.md`.
5. **Run the checks** of every sub-project the change touches.
6. **Commit on the feature branch**: Never directly on `master`.

### Bug Fix Workflow
When the user reports a bug:

1. **Diagnose**: Understand the bug.
2. **Create bugfix branch**: `bugfix/<short-name>` from `master`.
3. **Fix and test**.
4. **Commit on the bugfix branch**.

### Branch Rules
- NEVER commit directly to `master`.
- Branch naming: `feature/<name>` or `bugfix/<name>`, lowercase, hyphen-separated.
- If already on a feature/bugfix branch, continue on it.
- Pushing, opening a pull request and merging are the user's decisions.

### Documentation Update (mandatory before committing)

Every PR that changes observable behaviour MUST update the relevant documentation in the same branch. Check each item that applies:

- **New/removed/changed API endpoint?** → Update the `#[OA\...]` annotation on the controller method. Swagger is the single source of truth for endpoints — do NOT list endpoints in `oracles-api/README.md`.
- **Setup/commands/ports/services changed?** → Update root `README.md` and the relevant `compose*.yaml` docs.
- **Frontend stack or structure changed?** → Update `thelibrary/README.md` and `thelibrary/AGENTS.md`.
- **New environment variable?** → Add it to `docs/env-vars-production.md`.
- **Deployment/infra changed?** → Update `docs/despliegue-fly-io.md`.
- **New sub-project?** → Add it to the sub-projects table in root `AGENTS.md` and `README.md`.
- **Cloudflare Pages security headers changed?** → Update `thelibrary/public/_headers`.
