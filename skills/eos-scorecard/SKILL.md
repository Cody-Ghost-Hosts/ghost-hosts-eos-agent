---
name: eos-scorecard
description: Use when defining Scorecard measurables, logging weekly numbers, explaining what moved, or analyzing Scorecard trends
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.0.0
  updated: 2026-12-01
file-access: [data/scorecard/, templates/scorecard-metrics.md, templates/scorecard-week.md, data/accountability.md, data/issues/open/]
---

# eos-scorecard

Manage the weekly Scorecard — the 5–15 numbers that give an absolute pulse on the business. Define measurables, log weekly values, explain what moved and why, and escalate what stays off track.

## When to Use

- "Log scorecard" or "enter this week's numbers"
- "Define a new measurable" or "add a metric to the scorecard"
- "How are our numbers?" or "scorecard trend"
- "Show the scorecard" or "weekly numbers"
- "Which numbers are off track?" or "why did that number move?"
- Any weekly Scorecard review (typically during the L10 meeting)

## The Canonical Rules (do not soften these)

- **5–15 weekly measurables.** Fewer than 5 leaves blind spots; more than 15 and nothing gets attention. Five solid numbers beat fifteen weak ones.
- **Every measurable has exactly one owner and one weekly goal.** The goal is a number, not a range. Owners come from seats on the Accountability Chart (`data/accountability.md`).
- **13 weeks visible at a glance.** The weekly file and every trend view show a rolling 13 weeks.
- **Binary status. There is no yellow.** A measurable is `on_track` (met or beat the goal) or `off_track` (missed it). Binary drives clarity; "kind of on track" is how numbers die quietly.
- **Prefer leading, activity-based measurables** the team controls this week (messages answered within an hour, cleans completed on time) over lagging outcomes (monthly revenue, profit). A minority of current-state numbers (cash on hand) is fine.
- **Off-track has a mechanical consequence.** An off-track measurable drops to the Issues List in the same L10. A measurable off track for **3 consecutive weeks automatically becomes an Issue** for IDS — the agent drafts the Issue (see Escalation below); a human approves it.
- **The Scorecard is not a dashboard.** It is not a place to collect every metric in the business. If a number has no owner, no weekly goal, and no consequence when it misses, it does not belong here.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live files in `data/`. Never work from a template or a remembered copy when a live file exists.

### Key Files

| File | Purpose |
|------|---------|
| `data/scorecard/metrics.md` | Measurable definitions (names, owners, goals) |
| `data/scorecard/weeks/YYYY-WNN.md` | Weekly entries, including the Explainer notes |
| `templates/scorecard-metrics.md` | Template for the definitions file |
| `templates/scorecard-week.md` | Template for weekly entries |
| `data/accountability.md` | Accountability Chart (seat owners for ownership validation) |
| `data/issues/open/` | Where escalated measurables land as Issues (written by `eos-ids`) |

### Week Format

Weeks follow ISO 8601: `YYYY-WNN` (e.g., `2026-W07`). Week 1 is the week containing the first Thursday of the year.

## Process

### Mode: Define Measurables

Use when setting up the Scorecard or adding a measurable.

#### Step 1: Read Current Measurables

Read `data/scorecard/metrics.md`. If it doesn't exist, create it from `templates/scorecard-metrics.md` (show it first, get approval). Display the current table.

#### Step 2: Add or Edit a Measurable

For each new measurable, collect:

1. **Name** — what are we measuring? (e.g., "Guest messages answered within 1 hour %")
2. **Owner** — one person, from a seat on the Accountability Chart
3. **Weekly goal** — one target number (e.g., "95%", "10", "$50,000")
4. **Definition** — one sentence: exactly how the number is counted, so two people counting it get the same answer. A measurable without a written definition will drift.

#### Step 3: Validate

- **5–15 total.** Outside that range, say so and ask what to cut or what blind spot to fill.
- **One owner.** Not shared, not "the team."
- **A real number.** Specific and countable, not subjective.
- **Leading where possible.** If the proposed measurable is a lagging outcome, ask what weekly activity predicts it and whether that activity should be the measurable instead.
- **Seat alignment.** Cross-reference the owner against `data/accountability.md`. If the measurable falls under a different seat's roles, flag it: "This looks like it belongs to the [Seat] seat. Should [Seat Owner] own it?" A measurable that fits no seat may expose a gap in the Accountability Chart — say so.

#### Step 4: Update the File

Add the row to `data/scorecard/metrics.md`. Show the diff before writing; write only after approval.

---

### Mode: Log Weekly (with the Explainer)

Use to record this week's numbers. **This mode always ends with the Explainer (Step 5).** A week logged without explanations is unfinished.

#### Step 1: Determine the Week

Use the week the user names, otherwise the current ISO week. If `data/scorecard/weeks/YYYY-WNN.md` already exists, ask: "Week NN already has entries. Update it, or is this a different week?"

#### Step 2: Read Definitions

Read `data/scorecard/metrics.md` for the measurables, goals, and definitions.

#### Step 3: Collect Values

For each measurable, get the value — from the user, or from a source system the user has connected and pointed you at. Apply the written definition exactly; do not improvise a counting method. If a value isn't available, record it as missing. Never silently skip a measurable and never invent a value.

#### Step 4: Calculate Status and Write the Draft Entry

Status is mechanical: actual vs. the weekly goal → `on_track` or `off_track`. The user does not get to override status by opinion; if the goal itself is wrong, that's a Define conversation, not a logging edit.

Build the weekly file from `templates/scorecard-week.md`:

| Measurable | Owner | Goal | Actual | Status |
|------------|-------|------|--------|--------|
| Guest msgs answered ≤1 hr | [Owner] | 95% | 88% | off_track |

#### Step 5: The Explainer (required)

For **every measurable that moved materially or changed status**, and always for every off-track measurable, write a short plain-English explanation in the weekly file's Explainer section:

- **What moved:** the number, the direction, and the size of the move, in one sentence a smart outsider would understand.
- **Why it moved — labeled honestly.** Separate what the data shows from what you believe:
  - `Fact:` statements supported by the data in front of you (other measurables, Rock status, Issues, headlines the user provided).
  - `Hypothesis:` your best explanation for the cause, explicitly labeled as a hypothesis. A hypothesis is a draft for the owner to confirm or correct in the L10 — never state it as the cause.
- **So what:** if the move matters, say what it predicts or what breaks next if it continues. If it doesn't matter, say "no action suggested."

Example:

> **Guest messages answered ≤1 hr — 88% vs 95% goal (off track, 2nd week)**
> Fact: Response time slipped the same week open maintenance tickets rose from 14 to 23.
> Hypothesis: The guest-comms seat is absorbing maintenance follow-ups, which is crowding out first responses.
> So what: A third off-track week makes this an Issue automatically. Worth a headline in this week's L10.

#### Step 6: Show, Approve, Write

Show the complete weekly entry including the Explainer. Ask: "Save this week's Scorecard?" Write only after approval.

#### Step 7: Flag Off-Track Items

List the off-track measurables and note: "These drop to the Issues List in the L10." For any measurable at 3 consecutive off-track weeks, run Escalation (below).

---

### Mode: Trend Analysis

#### Step 1: Read Weekly Files

Read all files in `data/scorecard/weeks/`, sorted by week. Focus on the most recent 13 weeks.

#### Step 2: Build the 13-Week View

For each measurable, show the last 13 weeks at a glance:

```
Guest msgs ≤1 hr ([Owner]) — Goal: 95%
W01: 96% ✓  W02: 97% ✓  W03: 93% ✗  W04: 95% ✓
W05: 94% ✗  W06: 88% ✗  W07: 91% ✗  ...

On track: 9/13 weeks (69%)
Current streak: 3 weeks off track
```

#### Step 3: Flag Patterns

- **3+ consecutive weeks off track** → Escalation (below). This is mechanical, not a judgment call.
- **Declining trend over 4+ weeks**, even while technically on track → flag it.
- **Off track more than half of the 13 weeks** → the goal may be unrealistic or the problem is systemic. Say which you believe and why, labeled as a hypothesis.

---

### Escalation: Off-Track → Issue

When a measurable hits 3 consecutive off-track weeks:

1. Draft an Issue using the `eos-ids` format: stated problem = the measurable, its goal, and the streak; include a **drafted root-cause first pass** (a 5 Whys chain labeled DRAFT — see `eos-ids`).
2. Show the draft to the user. Ask: "Create this Issue?"
3. Only after approval, hand off to `eos-ids` Create mode to write the file. The owner confirms or corrects the root cause in the L10 — the agent never declares the cause.

## Human Gates (non-negotiable)

- **Show before writing.** Never modify `metrics.md` or a weekly file without showing the change and getting approval.
- **The owner owns the number.** The agent fetches, calculates, and explains; the owner confirms or contests the value and answers for it in the L10. If the owner disputes a value, record the dispute — do not silently change the number.
- **Hypotheses stay labeled.** Explanations of *why* a number moved are drafts until the owner confirms them.
- **No external writes.** This skill writes only inside `data/scorecard/`. It never sends messages, emails, or updates to any outside system.
- **Sensitive data.** On first use, remind the user: "Scorecard data is sensitive business information. Keep this folder private."

## Integration Notes

- **L10 (`eos-l10`)** reads the latest weekly file in its Scorecard segment — status only, no discussion; off-track items drop to the Issues List. The Explainer notes are the pre-read that makes that 5-minute segment possible.
- **IDS (`eos-ids`)** receives escalated measurables as Issues with a drafted root-cause first pass.
- **Accountability (`eos-accountability`)** is the source for who can own a measurable.
- **Read-only principle:** only `eos-scorecard` writes to `data/scorecard/`. Other skills read it.
