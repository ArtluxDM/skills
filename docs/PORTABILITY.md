# Portability guide

Use this checklist before adding or publishing a skill.

## Skill content

- No absolute local paths like `/Users/<name>/...`
- No employer/client/project-specific details unless the skill is intentionally private
- No secrets, tokens, credentials, keys, certs, webhook URLs, or private hostnames
- Commands should use placeholders or discover paths from the current project
- If a skill needs local context, use a placeholder and tell the agent to ask the user when unset

## Imported skills

- Add the upstream creator and URL to `SKILL_ORIGINS.md`
- Keep upstream license files inside the skill directory
- Avoid claiming imported skills as original work in README/docs

## Helper scripts/data

- Keep scripts deterministic and boring
- Remove caches and generated files before commit
- Prefer paths relative to the skill directory: `<skill-dir>/scripts/tool.py`
- Document required runtimes in the skill (`python3`, `node`, etc.)

## Release scan

Run:

```bash
./scripts/audit-public-safety.sh
```

Then manually inspect all matches. The scan intentionally flags words like `token` and `secret`, so security-related skills will have expected matches.
