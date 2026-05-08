---
name: new-project
description: Set up a new project in an empty or nearly empty folder with sensible defaults, git initialization, and a root `AGENTS.md`.
---

# New Project Setup

Use when starting a new project in an empty or nearly empty folder.

## Workflow

### Step 1: Gather Project Info

Ask for:

1. Project name
2. Tech stack
3. Project type
4. Important conventions or preferences

### Step 2: Initialize Git

If the folder is not already a git repo, run `git init`.

### Step 3: Create `AGENTS.md`

Write a project-root `AGENTS.md` tailored to the project. Include:

- Project name and description
- Tech stack
- Build, run, and test commands
- Code style and conventions
- Planned structure
- User-specific preferences

Keep it concise and practical.

### Step 4: Create Minimal Codex Scaffolding

Create project-local Codex scaffolding only when it adds real value. Prefer:

- `AGENTS.md`
- `.gitignore`
- Any project-specific helper scripts or docs that are clearly justified

Do not over-scaffold.

### Step 5: Optional Starter Skills

If the project clearly benefits, create project-local skills for things like:

- build-and-run
- lint-and-format
- test

Only add skills that match the chosen stack.

### Step 6: Summary

Summarize what was created and suggest the next implementation step.

## Rules

- Do not explore deeply before the initial clarification
- Be opinionated about good defaults
- Keep the setup minimal and useful
