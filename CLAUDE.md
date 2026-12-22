@AGENTS.md

## Claude Code only

- `AGENTS.md` above is the source of the rules. Change a rule there, not here.
- **Skills** (`.claude/skills/`): `/feature`, `/bugfix`, `/pr`.
- **Agents** (`.claude/agents/`): `project-manager-docs` writes specs; `backend-api-engineer`, `gameui-frontend-dev` and `mobile-app-developer` write code; `test-writer` writes tests; `devops-env-security` covers Docker, deployment and security.
- **Hooks** (`.claude/settings.json`): `check-branch.sh` blocks source edits on `master`, and a reminder fires when a controller, an infrastructure file or frontend source is edited.
- A high-risk change (see `AGENTS.md` → "Tier") gets `/code-review` medium on its range before the pull request.
