---
name: working-with-secrets
description: Use whenever the task involves secrets, API keys, tokens, passwords, certificates, SSH keys, or other sensitive values that should never appear in conversation context.
---

# Working With Secrets

Secrets must never appear as plaintext in the conversation.

## Architecture

Secrets are managed with SOPS + age:

- Secrets file: `{{AI_SECRETS_DIR}}/secrets.enc.json` (default local convention: `~/.config/ai-secrets/secrets.enc.json`)
- AI age key: `{{SOPS_AGE_KEY_FILE}}` (default local convention: `~/.config/sops/age/ai-keys.txt`)
- SOPS config: `{{AI_SECRETS_DIR}}/.sops.yaml` (default local convention: `~/.config/ai-secrets/.sops.yaml`)

## Shell Functions

Available shell functions:

| Function | Purpose | Who runs it |
|---|---|---|
| `ai-secret-set <key> <value>` | Store a secret the user already has | User only |
| `ai-secret-gen <key> [bytes]` | Generate and store a random secret | User or agent; value must never be printed |
| `ai-secret-run '<command>'` | Inject secrets as env vars for a subprocess | Agent |

## Workflow

### Generate a new secret

```bash
ai-secret-gen app_webhook_token 32
```

### Store an existing secret

Tell the user to run it themselves, for example:

```bash
ai-secret-set docker_hub_token "your-token-here"
```

Never include the real value in the conversation.

### Use secrets in commands

Wrap commands with `ai-secret-run` and reference env vars:

```bash
ai-secret-run 'curl -H "Authorization: Bearer $webhook_token" https://example.com/webhook/setup'
```

## Rules

1. Never print secret values
2. Never embed literal secrets in commands
3. Never read age private key files
4. For user-provided secrets, ask the user to run the storage command themselves
5. When in doubt, keep the sensitive step manual
