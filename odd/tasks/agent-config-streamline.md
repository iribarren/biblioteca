# Agent configuration streamline

**Objective:** move the Biblioteca workspace to the shared setup: `AGENTS.md` as the source of rules, the donations tier, skills in place of commands, and no agent state in the repository.

**Branch:** `chore/agent-config-streamline`, from `master`. Not pushed. The sub-projects `oracles-api/` and `thelibrary/` carry a branch of the same name.

## Decisions (user, 2026-12-22)

- Tier: free with donations. The project stays active.
- Other coding agents are used as well, so `AGENTS.md` is the source and `CLAUDE.md` imports it.
- Agent memory is untracked in public repositories; real credentials get rotated by the owner.

## Tasks

- [x] T1 `CLAUDE.md` became `AGENTS.md` (101 lines) with a "Tier: free with donations" section and a "Checks" block. The new `CLAUDE.md` (9 lines) imports it.
- [x] T2 The three commands became skills with the same names. `/pr` runs only when the user types it, and its template no longer adds an attribution line.
- [x] T3 The six agents lost the memory instructions pasted into each (about 135 lines apiece).
- [x] T4 The hooks moved from the tracked `settings.local.json` to a committed `.claude/settings.json`. Its 49 allow rules are gone (no effect in bypass mode), and so is the Stop hook. The edit reminder is now `doc-guard.sh`; for the frontend it speaks only when the structure changes, where the old one fired on every source edit.
- [x] T5 `.claude/agent-memory/` (14 files) and `.claude/settings.local.json` are untracked and ignored.
- [x] T6 `docs/third-party.md` added, empty, with what still has to be listed.

## Checks

- `doc-guard.sh` with four sample paths: three reminders, one silent, as intended.
- Not run: the PHPUnit, Vitest and Playwright suites (no source file changed).

## Follow-ups, none started

- **Credentials.** The untracked memory notes described credential values in tracked files of this workspace and of `oracles-api/`. The details went to the owner, not into this file. Rotation, and the decision on the git history, are the owner's.
- **`docs/La Biblioteca.pdf`.** Confirm who owns the game's text and that its terms allow a public copy and a donation link.
- **`docs/third-party.md` is empty.**
- **No licence file** in any of the three public repositories.
- **No CI** in the workspace or the sub-projects.
- `android/` is in the sub-projects table but is not checked out here.
- The memory files remain in the git history of this repository and of `thelibrary/`.
