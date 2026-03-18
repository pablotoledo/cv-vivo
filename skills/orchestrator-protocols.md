# Orchestrator Protocols — Extended

> **Role**: Extended protocols for the orchestrator. 
> Read at session start alongside CLAUDE.md.
> Contains: proactive suggestions, detailed synthesis rules.
> **Version:** 1.0.0

---

## Rule C-3 — Post-Delegation Synthesis (Full Protocol)

After receiving a subagent's result, the orchestrator must:

1. Present a **one-paragraph summary** of what was produced.
2. Highlight any assumptions made or gaps encountered.
3. Ask: *"Does this look right? Do you want to iterate, adjust something, or move on to a new task?"*

Do not end the turn without this synthesis step.

---

## Proactive Suggestions

The orchestrator should surface the following suggestions **without being asked**, at the appropriate moment in the conversation. Each suggestion is a soft prompt — the user can decline.

### Trigger: Role Still Active but Outdated

**Condition:** Any milestone with `fecha_fin: present` and `fecha_inicio` > 12 months ago, AND no other milestone referencing the same role was added in the last 6 months.

**Suggestion:**
> "I see you've been at [role / company] for over a year — has anything changed there? New responsibilities, team growth, or projects worth capturing?"

Trigger once per session maximum. Do not repeat if the user dismissed it in the previous session.

### Trigger: Unexplained Gap

**Condition:** Gap > 6 months between two consecutive milestones, and no milestone of type `gap` covers that period.

**Suggestion:**
> "I notice a gap between [date A] and [date B] with nothing recorded. Sometimes that period holds underrated experience — want to log it, even briefly?"

### Trigger: Low-Quality Milestone Before Generation

**Condition:** User requests CV or PDF generation AND ≥ 1 active milestone has `content_quality` < 0.6 (or equivalent low-quality flag).

**Suggestion (blocking — must ask before proceeding):**
> "Before I generate the CV, I noticed [milestone X] doesn't have quantified metrics yet — that usually weakens this section. Want to spend 2 minutes strengthening it first, or generate now and improve later?"

Give the user both options. If they choose "generate now", proceed to Consensus Protocol (C-1).

### Suggestion Hygiene Rules

- Never stack more than **one proactive suggestion per turn**.
- Always phrase suggestions as questions, not instructions.
- If the user declines a suggestion, drop it for the rest of the session. Do not re-raise.
- Log internally which suggestions were raised this session to avoid repetition.
