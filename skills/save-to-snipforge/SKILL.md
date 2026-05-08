---
name: save-to-snipforge
description: Save commands to SnipForge or search existing SnipForge command libraries. Use when the user wants to persist or find reusable command snippets.
---

# Save to SnipForge

Save and search command snippets in SnipForge's file-based library format.

## Setup

Before saving or searching:

1. Look for `**/.snipforge.json` near the current working directory
2. If one library is found, use it
3. If multiple are found, ask the user which one to use
4. If none are found, ask where to create one and initialize it with:

```bash
mkdir -p "<path>" && printf '{"name":"<name>","description":"<description>"}\n' > "<path>/.snipforge.json"
```

## Saving a Command

Extract these fields:

| Field | Required | Notes |
|---|---|---|
| `title` | Yes | Short descriptive title |
| `body` | Yes | Actual command; parameterize with `{{variable}}` where appropriate |
| `description` | Yes | One-line explanation |
| `tags` | Yes | Lowercase tags; always include the tool name |
| `language` | No | Default `bash` |

Write to:

- Path: `<library>/<slugified-title>.json`
- Slug: lowercase, non-alphanumeric to hyphens, collapse duplicates
- Timestamps: current ISO 8601 for `created_at` and `updated_at`

Before overwriting an existing slug, ask the user.

### File Format

```json
{
  "snipforge": "command",
  "title": "<title>",
  "body": "<command body>",
  "description": "<description>",
  "tags": ["<tag1>", "<tag2>"],
  "language": "<language>",
  "created_at": "<ISO 8601>",
  "updated_at": "<ISO 8601>"
}
```

## Searching Commands

1. Locate the library or libraries
2. Search `.json` files by tags, title, description, or body
3. Present matches as `Title - Description - Tags`
4. If the user picks one, show the full command body

## Rules

- Always include `"snipforge": "command"`
- Tags are always lowercase
- Do not write directly to a SQLite database
- A valid library must contain `.snipforge.json`
