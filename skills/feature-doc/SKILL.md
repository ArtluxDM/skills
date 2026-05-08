---
name: feature-doc
description: Create a feature doc in `docs/` that acts as both the implementation plan and the long-term developer reference for a feature.
---

# Feature Documentation

Create a feature doc in `docs/` that serves as the single source of truth from planning through implementation.

## Workflow

### Step 1: Understand the Feature

If the request is vague, clarify:

1. What problem does it solve?
2. Who uses it?
3. Is there prior discussion, a plan file, or research to consolidate?

### Step 2: Research the Codebase

Before writing:

1. Read `AGENTS.md` for project conventions
2. Check `docs/` for existing patterns
3. Identify the files likely to be affected
4. Check any existing context files for prior decisions

### Step 3: Draft the Doc

Create `docs/<feature-name>.md` with:

- User-facing overview at the top
- Usage section
- Developer reference
- Design decisions table
- Architecture details
- Key files table
- Implementation phases with deliverables and verification steps

Adapt the structure to the feature instead of forcing a rigid template.

### Step 4: Handle Existing Plans

If there is a separate plan or RFC:

1. Consolidate relevant material into the feature doc
2. Flag outdated or contradictory parts
3. Ask whether the older plan file should be deleted

### Step 5: Present and Confirm

Confirm:

1. The structure covers the feature
2. The phase split is sensible
3. No major design decisions are missing

## Rules

- One doc per feature
- User sections first
- Developer sections are authoritative
- Keep the doc updated as implementation evolves
- Avoid over-specifying future phases too early
