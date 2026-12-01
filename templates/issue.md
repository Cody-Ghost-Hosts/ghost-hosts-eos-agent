---
id: issue-001
title: "[Issue Title]"
priority: 1              # 1 (highest) - 5 (lowest)
category: process        # people | process | data | vision | traction
ids_stage: identified    # identified | discussed | solved
created: "{{date}}"
root_cause_status: draft # draft (agent-proposed) | confirmed (owner/team agreed)
---

# [Issue Title]

**Tee-up (Who, Who, One Sentence):**
> [Who is raising it, who are they talking to, the issue in one sentence]

## Identify

*The stated problem is usually a symptom. Dig to the real, root issue before discussing anything.*

**Stated problem:**
> [What was originally reported or observed]

**Root-cause first pass — DRAFT (agent-proposed, for the owner to confirm or correct):**

5 Whys:
1. Why? → [answer / evidence]
2. Why? → [answer / evidence]
3. Why? → [answer / evidence — mark any link `unverified` where evidence runs out]

**Draft root cause:**
> [One sentence. A controllable cause, not a person-blame.]

**Confirmed root cause** *(filled in the meeting, when the team agrees — then set `root_cause_status: confirmed`)*:
> [The real issue, in the team's words]

## Discuss

*Everyone's perspective, once. No tangents, no solving yet.*

- **[Name]:** [Perspective]
- **[Name]:** [Perspective]

## Solve

*The decision that makes this issue go away forever, plus its To-Dos. An issue with no To-Do is not solved.*

**Decision:**
> [What the team decided]

| Action | Owner | Due Date | Done |
|--------|-------|----------|------|
| [Specific, verifiable action] | [Name] | [YYYY-MM-DD] | [ ] |
| [Specific, verifiable action] | [Name] | [YYYY-MM-DD] | [ ] |

**Cascading messages** *(who outside the room must hear this, and who tells them)*:
- [Message] — delivered by [Name]

---

*When solved, set `ids_stage: solved` and move this file from `data/issues/open/` to `data/issues/solved/`. Never delete a solved issue — it is the audit trail.*
