---
name: eos-rocks
description: Use when setting, drafting, tracking, or scoring quarterly Rocks
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.1.0
  updated: 2026-12-01
file-access: [data/rocks/, templates/rock.md, data/vision.md, data/accountability.md]
---

# eos-rocks

Manage quarterly Rocks — the 3–7 most important things the company must complete in the next 90 days. Draft them, track them weekly with what each one needs to move forward, and score them honestly at quarter end.

## When to Use

- "Set Rocks for this quarter" or "let's plan our quarterly priorities"
- "Draft Rocks from our 1-Year Plan"
- "Rock status" or "how are our Rocks tracking?"
- "What's blocking this Rock?" or "what does this Rock need this week?"
- "Score Rocks" or "end of quarter review"
- "Create a Rock" or "add a Rock for [person]"

## The Canonical Rules (do not soften these)

- **3–7 Rocks for the company/team per quarter.** Not 2, not 12. If everything is a priority, nothing is.
- **Derived, not brainstormed.** Rocks come from the V/TO: the 1-Year Plan's goals determine what must happen this quarter. The setting process is: build a list of 10–20 candidates from the 1-Year Plan and long-term Issues → debate → cut ruthlessly to 3–7.
- **One owner per Rock.** Never shared. Owners come from seats on the Accountability Chart.
- **Keep individual loads small.** Company Rocks total 3–7; most Implementer guidance caps one person's total Rocks at about 3. If someone owns more, flag it as a capacity risk.
- **SMART.** Specific (one sentence describing the end state — begin with the end in mind), Measurable (done/not done can be called), Attainable (capacity exists; moonshots belong in the 10-Year Target), Relevant (traces to a 1-Year Plan goal), Timely (due at quarter end).
- **Binary scoring.** At quarter end a Rock is **done or not done — no partial credit.** The healthy team target is **80%+ of Rocks done** per quarter, not 100%.
- **A Rock is not business-as-usual.** Ongoing duties ("run payroll," "answer guest messages") are seat responsibilities, not Rocks. A Rock creates a new state of the world.
- **A Rock is not a To-Do.** Anything finishable in about 7 days is a To-Do (`eos-todos`). A Rock takes more than 7 days and up to 90.
- **Weekly discipline:** in the L10, each owner reports only "on track" or "off track." Off-track Rocks drop to the Issues List.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live files in `data/`. Never work from a template or a remembered copy when a live file exists.

### Key Files

| File | Purpose |
|------|---------|
| `data/rocks/YYYY-QN/` | Rock files for each quarter (e.g., `data/rocks/2026-Q1/`) |
| `data/vision.md` | V/TO — the 1-Year Plan Rocks must trace to |
| `templates/rock.md` | Template for new Rock files |
| `data/accountability.md` | Accountability Chart (seat owners for Rock-owner alignment) |

### Rock File Format

Each Rock is a markdown file with YAML frontmatter:

```yaml
id: rock-001
title: "Launch Beta Program"
owner: "brad"
quarter: "2026-Q1"
status: on_track       # on_track | off_track | complete | dropped | not_done
created: "2026-01-02"
due: "2026-03-31"
needs_this_week: "Confirm venue contract signature"   # what moves this Rock forward this week
```

**Status values (weekly):** `on_track`, `off_track`.
**Status values (quarter-end scoring):** `complete` (the measurable outcome was achieved), `not_done` (pursued and missed), `dropped` (deliberately deprioritized or re-scoped away — a choice, not a failure; keep the words distinct because they teach different lessons).

**File naming:** `rock-NNN-slug.md`. **IDs are globally sequential across all quarters** — never restart numbering in a new quarter; scan every quarter folder, take the highest ID, increment.

**Milestones:** 3–5 checkpoints per Rock, either as a frontmatter `milestones` array (title, optional due date, status `todo`/`in_progress`/`done`) or a markdown checklist in the body. Tracking prefers the frontmatter array when present.

### Quarter Format

`YYYY-QN`: Jan–Mar = Q1, Apr–Jun = Q2, Jul–Sep = Q3, Oct–Dec = Q4.

## Process

### Mode: Setting Rocks (Quarterly)

Use at the Quarterly Session to set the new quarter's Rocks. **The agent drafts; the team commits.** A Rock the agent "set" without the team's explicit commitment in the room is not a Rock — it is a suggestion. Keep the agent out of the commitment moment: prepare everything up to it, format everything after it.

#### Step 1: Determine the Quarter

Use the quarter named, otherwise the upcoming/current quarter. If setting Rocks for a quarter that has already started or ended, warn and confirm.

#### Step 2: Build the Candidate List

Read the **1-Year Plan** from `data/vision.md` and any existing Rocks for the quarter. From the 1-Year Plan goals and the long-term Issues List, draft **10–20 candidate Rocks**. For each candidate, show its trace: "supports 1-Year Goal #2."

Also run the two disqualifiers on every candidate:
- **BAU test:** "Is this something the seat already does every week?" If yes, it is not a Rock.
- **To-Do test:** "Could this be finished in about 7 days?" If yes, it is a To-Do.

#### Step 3: The Cut (human decision)

Present the candidate list. The team debates and cuts to **3–7 Company Rocks**. The agent may show the consequences of a cut list (which 1-Year goals would have no supporting Rock) but does not choose the final list.

#### Step 4: Write Each Rock

For each surviving Rock, collect and validate:

1. **Title** — short, specific (e.g., "Onboarding system live for all new properties")
2. **Owner** — one person, from a seat on the Accountability Chart
3. **Measurable outcome** — the end state, stated so anyone could verify done/not done
4. **Milestones** — 3–5 checkpoints; ask whether to add due dates (frontmatter array) or keep a checklist
5. **First "needs this week"** — the single next thing that moves it forward

Validate: SMART check; alignment to a 1-Year Plan goal (flag any Rock that traces to nothing); seat alignment (flag if the Rock's subject belongs to a different seat); per-person load (flag any owner over ~3 Rocks); due date = last day of the quarter.

#### Step 5: Write the Files

Use `templates/rock.md`. Show each complete file before writing; write only after approval. End with the quarter summary table:

| Rock | Owner | Due |
|------|-------|-----|
| Onboarding system live | [Owner] | 2026-03-31 |

---

### Mode: Tracking Rocks (Weekly)

Use for the weekly check and the L10 Rock Review pre-read.

#### Step 1: Read All Rocks

Read all Rock files in the current quarter's folder. Parse frontmatter and milestones.

#### Step 2: Status Table — with "What's Needed to Move Forward"

For every Rock, show status, milestone progress, **and the one thing needed this week** (`needs_this_week` from the file; if empty or stale, draft a proposed next step from the milestone list and label it `proposed`):

| Rock | Owner | Status | Milestones | Needed this week |
|------|-------|--------|------------|------------------|
| Onboarding system live | [Owner] | on_track | 2/5 | Owner signs off checklist v2 (proposed) |
| Hire maintenance tech | [Owner] | off_track | 0/4 (1 overdue) | Decide: raise comp band or widen search |

Milestone progress: count `done` vs total from the frontmatter array when present, else parse the body checklist. Flag overdue milestones (due date passed, not done).

Rules for this table:
- **Off-track is a fact, not a discussion.** Record it; the discussion happens in IDS.
- **Every Rock gets a "needed this week" line, every week.** A Rock with nothing needed this week is either done, dropped, or not a Rock. If the owner cannot name the next step, that itself is the flag: "No next step named — candidate for the Issues List."
- The agent may *propose* the next step from milestones and notes; the owner confirms or replaces it. Never silently overwrite an owner's stated next step.

#### Step 3: Update Status

To change a Rock's status or its `needs_this_week`: show the current value, show the diff, get approval, write, and append a dated note to the Rock's Notes section (`- YYYY-MM-DD: [what changed]`). Every change leaves a dated note — the file is the audit trail.

---

### Mode: Scoring Rocks (End of Quarter)

#### Step 1: Load All Rocks for the Quarter

#### Step 2: Score Each Rock — Binary

For each Rock, the owner calls it: **complete** (measurable outcome achieved), **not_done** (pursued, missed), or **dropped** (deliberately deprioritized/re-scoped). No percentages, no partial credit. The agent presents the evidence (milestones, notes) but the owner makes the call.

Append a dated scoring entry to each Rock's Notes and show the diff before writing.

#### Step 3: Quarter Scorecard

```
Q1 2026 Rock Scorecard
━━━━━━━━━━━━━━━━━━━━━━
Complete: 4/6 (67%)
Target: 80%+

✓ Onboarding system live ([Owner])
✗ Hire maintenance tech ([Owner]) — not_done
```

Below 80%: flag it for the Quarterly Session — "Were the Rocks wrong, too many, or under-resourced? That is an IDS topic for the Quarterly, not a blame exercise."

## Human Gates (non-negotiable)

- **The agent drafts Rocks; humans commit to them.** Never present an agent-drafted Rock as set. Commitment happens in the Quarterly Session, in the room.
- **The owner calls their own Rock** at scoring time — done, not done, or dropped. The agent shows evidence, never the verdict.
- **Show before writing.** No Rock file is created or modified without the user seeing it and approving.
- **No external writes.** This skill writes only inside `data/rocks/`.
- **Sensitive data.** On first use, remind the user: "Rocks are your strategic priorities. Keep this folder private."

## Integration Notes

- **V/TO (`eos-vto`)** supplies the 1-Year Plan every Rock must trace to. If Rocks don't align, suggest a V/TO alignment check.
- **L10 (`eos-l10`)** reads Rock status in its Rock Review segment — on track / off track only; off-track Rocks drop to the Issues List, where the "needed this week" line is the starting evidence.
- **To-Dos (`eos-todos`)** takes the sub-7-day work that fails the To-Do test, and the weekly next steps owners commit to in the L10.
- **Accountability (`eos-accountability`)** validates that Rock owners match seat responsibilities.
- **Read-only principle:** only `eos-rocks` writes to `data/rocks/`. Other skills read it.
