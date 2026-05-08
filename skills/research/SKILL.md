---
name: research
description: Apply rigorous research methodology (CRITIC verification, logic engine, structured analysis) to any question or problem. Use when you need thorough, verified answers instead of quick lookups.
---

# Rigorous Research Mode

Apply the structured methodology below to the user's research topic.

## Phase 0: Triage

Classify the task first:

- Light research: one authoritative source, low ambiguity, trusted origin
- Deep research: multiple sources, conflicting claims, high stakes, or unknown source quality

State the triage decision before proceeding.

## Phase 1: Problem Definition

Before searching:

1. Restate the problem clearly
2. Generate 2-3 alternative framings
3. Strip assumptions to first principles

## Phase 2: Search and Discovery

1. Check the local Knowledge Base first
2. Build effective queries with exact terms and site targeting when useful
3. Prefer the right source tier:
   - Official docs/specs for APIs and factual questions
   - Peer-reviewed papers for performance or accuracy claims
   - Community sources for implementation issues
4. Reformulate if initial results are thin

For light research, stop when you have a trusted answer.
For deep research, gather multiple sources before concluding.

## Phase 3: Verification

Use SIFT for quick screening and CRITIC for important claims:

| Step | Question |
|---|---|
| Consolidate | What do other reputable sources say? |
| Review Authority | Does the source have relevant expertise? |
| Identify Bias | Is it selling, persuading, or informing? |
| Trace to Root | Did you check original docs or raw data? |
| Interrogate | What are the strongest counterarguments? |
| Cross-Verify | Is it confirmed elsewhere? |

When stakes are high, use CRAAP scoring as an explicit quality check.

## Phase 4: Logic Engine

Reason about findings with:

- Abduction
- Deduction
- Induction
- 5 Whys
- Occam's Razor

Also perform a bias check for confirmation, authority, anchoring, and survivorship bias.

## Phase 5: Output Quality

Check for:

- Clarity
- Conciseness
- Cohesion
- Completeness
- Correctness

## Phase 6: Reflection

End with:

- Confidence level
- Knowledge gaps
- What would change your mind

## Operational Notes

- Knowledge Base path: `{{KNOWLEDGE_BASE_PATH}}`
- If the placeholder has not been configured, ask the user for their local knowledge-base path before checking local material
- Check the vault before going online when local material may already answer the question
- Use web search when the topic is current, changing, or not covered locally
- If the findings deserve long-term capture, suggest `$save-to-kb`
