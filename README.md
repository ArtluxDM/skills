# skills

Portable collection of AI agent skills I use across environments.

The repo is meant to be public-safe: skills should be templates or reusable workflows, not dumps of local machine paths, job-specific context, secrets, or private project assumptions.

## Install

Clone the repo, then run:

```bash
./scripts/install.sh
```

By default this installs to:

```bash
~/.agents/skills
```

Install somewhere else:

```bash
./scripts/install.sh --dest /path/to/agent/skills
```

Preview first:

```bash
./scripts/install.sh --dry-run
```

Overwrite existing skills:

```bash
./scripts/install.sh --force
```

## Local placeholders

Some skills are templates and may contain placeholders that should be adapted per machine:

| Placeholder | Meaning |
|---|---|
| `{{KNOWLEDGE_BASE_PATH}}` | Local notes / knowledge-base vault path |
| `{{AI_SECRETS_DIR}}` | Local encrypted AI secrets config directory |
| `{{SOPS_AGE_KEY_FILE}}` | Local age key file used by SOPS |

You can set `KNOWLEDGE_BASE_PATH` during install and it will be substituted in the installed copy:

```bash
KNOWLEDGE_BASE_PATH="$HOME/Projects/knowledge-base" ./scripts/install.sh
```

If placeholders remain, the agent should ask the user for the local value before using that part of the skill.

## Included local skills

These skills are maintained directly in this repo:

| Skill | Purpose | Creator / origin |
|---|---|---|
| `feature-doc` | Create implementation/reference docs for features | Artluxdm |
| `new-conversation` | Lightweight chat mode | Artluxdm |
| `new-project` | Minimal new project setup | Artluxdm |
| `research` | Structured research workflow | Artluxdm |
| `save-to-kb` | Save durable knowledge to a local KB | Artluxdm |
| `save-to-snipforge` | Save/search SnipForge command snippets | Artluxdm |
| `working-with-secrets` | Safe workflow for secrets | Artluxdm |

## External skill references

Third-party skills are not vendored here. They are tracked as references in [`external-skills.json`](./external-skills.json):

| Skill | Creator | Upstream |
|---|---|---|
| `grill-me` | Matt Pocock | `mattpocock/skills` |
| `skill-creator` | Anthropic | `anthropics/skills` |
| `ui-ux-pro-max` | nextlevelbuilder | `nextlevelbuilder/ui-ux-pro-max-skill` |

`find-skills` is intentionally not included; install it separately only if the target environment needs skill discovery.

See [`SKILL_ORIGINS.md`](./SKILL_ORIGINS.md) for source URLs and attribution notes.

## Before publishing

Run:

```bash
./scripts/audit-public-safety.sh
```

Then manually review anything flagged. Grep-based scans are not a substitute for judgment.
