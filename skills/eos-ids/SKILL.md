---
name: eos-ids
description: Use when capturing issues on the Issues List, prioritizing them, or running IDS (Identify, Discuss, Solve) on an issue
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.2.0
  updated: 2026-12-02
file-access: [data/issues/, templates/issue.md, data/vision.md, data/todos/]
---

# eos-ids

Run IDS — the Issues Solving Track. Capture everything on the Issues List first, prioritize the top 3, Identify the real root cause, Discuss once with all input on the table, and Solve so the issue goes away forever — ending in owned To-Dos and cascading messages.

## When to Use

- "We have an issue" or "add that to the Issues List"
- "IDS this" or "let's Identify, Discuss, Solve"
- "What are our open issues?" or "show the Issues List"
- "Prep this issue for the L10" or "draft the root cause"
- "Solve [issue]" or "close this issue"
- During the L10 meeting's IDS segment

## The Canonical Rules (do not soften these)

- **Capture first, solve later.** Every problem, obstacle, opportunity, and idea goes on an Issues List when it surfaces. Hallway-solving is how the same issue comes back monthly.
- **There are three Issues Lists:** the **V/TO Issues List** (long-term/strategic — parked for the Quarterly Session), the **Leadership Team Issues List** (weekly/tactical — worked in the L10; this is `data/issues/`), and **Departmental Issues Lists**. Long-term issues do not belong in the weekly L10; park them on the V/TO list.
- **Prioritize the top 3.** At the start of IDS, pick the 3 most important/urgent issues — not the first 3 on the list. Solve #1 completely before touching #2. When the 3 are done and time remains, pick the next 3. Healthy teams solve 5–10 issues a week in the 60-minute IDS block.
- **Identify is where root cause lives.** The stated issue is usually a symptom. Dig — with the 5 Whys — until the team agrees on the real, root issue. Do not discuss solutions before this is done. (Fishbone diagrams are not an EOS tool; the 5 Whys is the technique.)
- **"Who, Who, One Sentence."** The person teeing up an issue states: who is teeing it up, who they are talking to, and the issue in one sentence. Then the digging starts.
- **Discuss happens once.** Everyone puts all options, concerns, and data on the table, openly. Everything said once — no re-hashing, no politeness loops.
- **Solve means "go away forever."** The output is a decision plus concrete To-Dos: **each To-Do has one owner and a due date, most due within 7 days** — plus any **cascading message** (a decision people outside the room must hear, assigned to a person to deliver). An issue with no To-Do is not solved; it is just discussed.
- **IDS is not "root cause analysis."** Root-cause digging is only the I. Skipping the List, the prioritization, the Discuss discipline, or the Solve decision deletes most of the system.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live files in `data/`. Never work from a template or a remembered copy when a live file exists.

### Key Files

| File | Purpose |
|------|---------|
| `data/issues/open/` | Open issues on the Leadership Team Issues List |
| `data/issues/solved/` | Solved issues (the audit trail — never delete) |
| `templates/issue.md` | Template for new issue files |
| `data/vision.md` | V/TO — long-term issues park in its Issues List section |
| `data/todos/` | Where Solve To-Dos are tracked (written by `eos-todos`) |

### Issue File Format

```yaml
id: issue-001
title: "Slow property onboarding"
priority: 1            # 1 (highest) – 5 (lowest)
category: process      # people | process | data | vision | traction
ids_stage: identified  # identified | discussed | solved
created: "2026-02-06"
root_cause_status: draft   # draft (agent-proposed) | confirmed (owner/team agreed)
```

**File naming:** `issue-NNN-slug.md`. IDs are globally sequential across both `open/` and `solved/` — scan both before assigning.

## Process

### Mode: List and Prioritize

1. Read all files in `data/issues/open/`. Display sorted by priority:

```
Open Issues (6 total):
━━━━━━━━━━━━━━━━━━━━
P1  issue-003  Slow property onboarding     [process]  identified
P1  issue-007  Key owner churning           [people]   discussed
P2  issue-001  Scorecard number keeps missing [data]   identified
```

2. **Recommend a top 3** for the next IDS block, with one line of reasoning each (age, priority, what it blocks, whether a drafted root cause is waiting for confirmation). The team picks the actual top 3 — the recommendation is a starting point, not the decision.
3. Cluster check: if several open issues share an obvious root, say so. Three symptoms of one cause should be IDS'd as one issue.

If no open issues exist: "No open issues. When one surfaces, capture it here first — don't solve it in the hallway."

---

### Mode: Create Issue (Capture + Identify)

#### Step 1: Name It

Short title, plus the "Who, Who, One Sentence" statement.

#### Step 2: Root-Cause First Pass (agent drafts, humans confirm)

**Before the meeting**, the agent drafts the root-cause work so the team starts from something concrete instead of a blank page:

1. Take the stated problem as given. Do not argue with it.
2. Draft a **5 Whys chain**: ask "why is that happening?" of each answer, 3–5 rounds, using only evidence available in the data (Scorecard trends, Rock notes, prior Issues, To-Do completion patterns). Where evidence runs out, mark the link `unverified`.
3. Land on a **draft root cause** — one sentence, a controllable cause, not a person-blame ("no checklist exists" is a cause; "the cleaner is careless" is not).
4. Write it into the issue file's Identify section, clearly headed **DRAFT — for the owner to confirm or correct**, and set `root_cause_status: draft`.

In the meeting, the owner/team walks the chain: confirm it, correct a link, or replace it. When they agree on the real issue, update the file and set `root_cause_status: confirmed`.

**The agent never declares the root cause.** A draft the team rubber-stamps without reading is a process failure — if confirmation comes with no engagement, prompt once: "Want to pressure-test link 3 before we lock it?"

#### Step 3: Classify

- **Priority** 1–5.
- **Category:** people (right person/right seat), process (how work gets done), data (numbers/reporting gaps), vision (direction/alignment), traction (execution/follow-through).
- **Which list?** If the issue is long-term/strategic, it belongs on the V/TO Issues List for the Quarterly — say so and record it there instead.

#### Step 4: Generate the ID and Write

Scan `open/` and `solved/` for the highest ID, increment. Build the file from `templates/issue.md`, show it complete, get approval, write to `data/issues/open/`.

---

### Mode: Discuss

1. Open the issue; show the Identify section (and whether the root cause is draft or confirmed — if still draft, confirm it first; Discuss on an unconfirmed root cause wastes the room).
2. Capture each participant's perspective in the Discuss section. Rules: everyone speaks, no one dominates, stay on this issue, **no solving yet**.
3. Show the diff, get approval, set `ids_stage: discussed`, write.

---

### Mode: Solve

#### Step 1: The Decision (human, in the room)

Ask: "What's the solve — the decision that makes this issue go away forever?" The team decides. The agent may lay out options surfaced in Discuss with trade-offs; it does not pick.

#### Step 2: To-Dos

For each action: **Action** (specific, verifiable) · **Owner** (one person, never "the team") · **Due date** (most within 7 days; if a date lands beyond 14 days, ask whether it's really a Rock). At least one To-Do is required — no exceptions.

#### Step 3: Cascading Messages

Ask: "Who outside this room needs to hear this decision?" Record each cascading message with the person who will deliver it. (The L10 Conclude segment reads these back.)

#### Step 4: Close the Issue

Fill the Solve section (decision, To-Do table, cascading messages), set `ids_stage: solved`, show the diff, get approval, write. Move the file to `data/issues/solved/`. Then hand the To-Dos to `eos-todos` Create mode with `source: ids` — suggest it; let the user initiate.

---

### Mode: Full IDS (in the L10)

Run top-3 prioritization, then Identify → Discuss → Solve on each issue in order, completely, before moving to the next. Same rules as the modes above, back to back. The meeting file records the work; issue files are written by this skill.

## Human Gates (non-negotiable)

- **Root causes are confirmed by people, never declared by the agent.** Drafts are labeled drafts until the owner/team agrees.
- **The Solve decision belongs to the team.** The agent presents options; it never decides, and never records a decision nobody made.
- **People issues stay human.** If an issue is really about a person's fit or capacity, the agent captures and structures it — it does not diagnose the person or recommend consequences. Those calls belong to the leadership team (see `eos-accountability`).
- **Show before writing.** No issue file is created, updated, or moved without the user seeing the change and approving.
- **No external writes.** This skill writes only inside `data/issues/`.
- **Sensitive data.** On first use, remind the user: "Issues can contain sensitive business and personnel matters. Keep this folder private."

## Integration Notes

- **Scorecard (`eos-scorecard`)** escalates measurables off track for 3 consecutive weeks into this skill as drafted Issues, root-cause first pass included.
- **L10 (`eos-l10`)** surfaces the prioritized list in its IDS segment (60 minutes); this skill does the per-issue work.
- **To-Dos (`eos-todos`)** tracks every Solve output with `source: ids`.
- **V/TO (`eos-vto`)** holds the long-term Issues List; vision-category issues reference `data/vision.md`.
- **Read-only principle:** only `eos-ids` writes to `data/issues/`. Other skills read it.
