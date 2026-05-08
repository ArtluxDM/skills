# skills

Portable agent skill collection and templates.

## Project type

Markdown-first repository for AI agent skills. Some skills include helper scripts/data.

## Structure

- `skills/<skill-name>/SKILL.md` — local installable skill definitions
- `external-skills.json` — references to third-party skills that are not vendored
- `scripts/install.sh` — copies local skills into an agent skills directory
- `docs/` — repo notes and portability guidance
- `SKILL_ORIGINS.md` — attribution and source tracking

## Commands

```bash
# Install all skills to the default user-level location
./scripts/install.sh

# Install somewhere else
./scripts/install.sh --dest /path/to/agent/skills

# Preview without writing
./scripts/install.sh --dry-run

# Public-safety scan before publishing
./scripts/audit-public-safety.sh
```

## Conventions

- Keep skills portable: avoid absolute machine paths, personal project paths, employer context, and literal secrets.
- Use placeholders for local-only values: `{{KNOWLEDGE_BASE_PATH}}`, `{{AI_SECRETS_DIR}}`, etc.
- Do not vendor third-party skills unless intentionally maintaining a fork; add upstream references to `external-skills.json` instead.
- Do not commit generated caches (`__pycache__`, `.DS_Store`, packaged `.skill` files unless intentionally released).
- Prefer small, focused skill instructions over broad personal-agent configuration.
