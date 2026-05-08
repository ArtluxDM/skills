# Skill origins and attribution

This repo vendors only local Artluxdm skills. Third-party skills are tracked as upstream references so public distribution does not accidentally relicense or fork someone else's work.

## Local skills included in `skills/`

| Skill | Creator / source | License notes |
|---|---|---|
| `feature-doc` | Artluxdm | Covered by repo license unless stated otherwise |
| `new-conversation` | Artluxdm | Covered by repo license unless stated otherwise |
| `new-project` | Artluxdm | Covered by repo license unless stated otherwise |
| `research` | Artluxdm | Covered by repo license unless stated otherwise |
| `save-to-kb` | Artluxdm | Covered by repo license unless stated otherwise |
| `save-to-snipforge` | Artluxdm | Covered by repo license unless stated otherwise |
| `working-with-secrets` | Artluxdm | Covered by repo license unless stated otherwise |

## External references only

These are not copied into this repository. Install from upstream when wanted.

| Skill | Creator / source | Source URL | Upstream skill path | Notes |
|---|---|---|---|---|
| `grill-me` | Matt Pocock | https://github.com/mattpocock/skills | `skills/productivity/grill-me/SKILL.md` | Reference only |
| `skill-creator` | Anthropic | https://github.com/anthropics/skills | `skills/skill-creator/SKILL.md` | Reference only; upstream includes Apache-2.0 licensing |
| `ui-ux-pro-max` | nextlevelbuilder | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | `.claude/skills/ui-ux-pro-max/SKILL.md` | Reference only |

## Intentionally omitted

| Skill | Creator / source | Source URL | Reason |
|---|---|---|---|
| `find-skills` | Vercel Labs | https://github.com/vercel-labs/skills | Not necessary for this collection; install separately only in environments that need skill discovery |

Source metadata was taken from the local `~/.agents/.skill-lock.json` where available.
