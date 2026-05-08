---
name: save-to-kb
description: Capture durable knowledge from the current conversation into the local Knowledge Base.
---

# Save to Knowledge Base

Capture useful knowledge from the current conversation into the Knowledge Base.

## Workflow

### Step 1: Identify What to Capture

Extract durable knowledge such as:

- Technical concepts
- Architectural decisions
- Research findings
- Solutions and patterns

If the user specifies a focus, scope to that topic.

### Step 2: Prepare the Content

Synthesize the conversation into a clean, structured summary organized by concept rather than chronology.

### Step 3: Write to the Knowledge Base

Knowledge Base path: `{{KNOWLEDGE_BASE_PATH}}`

If the placeholder has not been configured, ask the user for their local knowledge-base path before writing.

Before writing:

1. Read the vault conventions
2. Check the master index at `_meta/index.md`
3. Decide whether to update an existing topic or create a new one
4. Write or update the article
5. Regenerate the index if the vault workflow requires it

### Step 4: Confirm

Tell the user what was saved and where.

## Rules

- Do not re-research the topic unless the user asks
- Keep the content factual and durable
- Split clearly distinct topics into separate KB entries when appropriate
