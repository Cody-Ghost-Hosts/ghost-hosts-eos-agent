---
name: eos-scorecard
description: Use when defining Scorecard measurables, logging weekly numbers, explaining what moved, or analyzing Scorecard trends
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.2.0
  updated: 2026-12-02
file-access: [data/scorecard/, templates/scorecard-metrics.md, templates/scorecard-week.md, data/accountability.md, data/issues/open/, CONNECTIONS.md]
---

# eos-scorecard

Manage the weekly Scorecard — the 5–15 numbers that give an absolute pulse on the business. Define measurables, log weekly values, explain what moved and why, and escalate what stays off track.

## When to Use

- "Log scorecard" or "enter this week's numbers"
- "Define a new measurable" or "add a metric to the scorecard"
- "How are our numbers?" or "scorecard trend"
- "Show the scorecard" or "weekly numbers"
- "Which numbers are off track?" or "why did that number move?"
- "Run the self-check" or "check our scorecard data"
- Any weekly Scorecard review (typically during the L10 meeting)

## The Canonical Rules (do not soften these)

- **5–15 weekly measurables.** Fewer than 5 leaves blind spots; more than 15 and nothing gets attention. Five solid numbers beat fifteen weak ones.
- **Every measurable has exactly one owner and one weekly goal.** The goal is a number, not a range. Owners come from seats on the Accountability Chart (`data/accountability.md`).
- **13 weeks visible at a glance.** The weekly file and every trend view show a rolling 13 weeks.
- **Binary status. There is no yellow.** A measurable is `on_track` (met or beat the goal) or `off_track` (missed it). Binary drives clarity; "kind of on track" is how numbers die quietly.
- **Status is computed, never typed.** The agent calculates status from the goal and the actual, every time. A status a human types into the table is not a status — if a recorded status disagrees with the computed one, the computed one wins and the disagreement is flagged. Nobody talks a number back on track.
- **No silent blanks.** An actual that is not recorded is a named state, **MISSING**, and a week containing a MISSING row cannot be closed. A measurable whose source cannot produce the number yet is **DARK**: it shows as DARK with its dependency named (never "No data"), sits on the week file's Waiting On line, and is excluded from the on/off-track rollup until it lights up.
- **Every measurable is typed and sourced.** Each one declares a type — `count`, `percent`, `currency`, `yes/no`, or `parts` (a pair stored as numerator and denominator, displayed computed) — and names one source system with a feed state (CONNECTED, MANUAL with a cadence, or DARK with its dependency and unblocking Rock). A count field takes a count; a ratio typed into it is rejected, with the reason stated. A measurable with no source named does not ship. See `CONNECTIONS.md`.
- **Goals are required from week 2.** A measurable may run goal-less in its first week while the team calibrates. After that, the self-check fails any measurable still missing a goal. A flow count the team only reviews declares its goal as `report`: exempt from status, never exempt from being recorded.
- **100% goals get a warning, not a veto.** A percent goal set at 100% on a small weekly count means one miss fails the whole week. At setup, warn plainly, show the relevant starter default, record in `metrics.md` that the warning was shown — and the team's number stands.
- **Facts live in one place.** A fact stated on the V/TO's 1-Year Plan (units under management, say) is canonical there. Other files reference it; they do not restate it. A restatement that disagrees is a conflict to reconcile, flagged by the self-check — never smoothed over.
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
| `CONNECTIONS.md` | The connections registry: source categories, feed states, the setup connection check |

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
3. **Type** — `count`, `percent`, `currency`, `yes/no`, or `parts` (numerator and denominator stored as a pair). The type decides what a valid actual looks like; a count field will not accept a ratio.
4. **Weekly goal** — one target number (e.g., "95%", "10", "$50,000"), or `report` for a flow count the team reviews without pass/fail. If the goal is a percent set at 100%, give the sanity warning now: on a small weekly count, one miss fails the week. Show the starter default if one exists, record in `metrics.md` that the warning was shown, and keep the team's number.
5. **Definition** — one sentence: exactly how the number is counted, so two people counting it get the same answer. A measurable without a written definition will drift.
6. **Source and feed state** — run the connection check (below) and record where this number comes from.

#### Step 3: Validate

- **5–15 total.** Outside that range, say so and ask what to cut or what blind spot to fill.
- **One owner.** Not shared, not "the team."
- **A real number.** Specific and countable, not subjective.
- **Leading where possible.** If the proposed measurable is a lagging outcome, ask what weekly activity predicts it and whether that activity should be the measurable instead.
- **Seat alignment.** Cross-reference the owner against `data/accountability.md`. If the measurable falls under a different seat's roles, flag it: "This looks like it belongs to the [Seat] seat. Should [Seat Owner] own it?" A measurable that fits no seat may expose a gap in the Accountability Chart — say so.
- **Goal present, or week-1 grace noted.** A measurable with no goal is allowed in its first week only; say so out loud and note it, because the self-check will fail it from week 2.
- **Type fits the count.** If the team describes the number as a ratio ("closed out of opened"), the type is `parts`, not `count` — fix the type now, not when the first ratio lands in a count field.

#### Step 4: The Connection Check

For every measurable being defined (and for the whole starter set at setup), walk the company's actual stack — which property management system, which guest-messaging setup, which operations platform, which pricing tool, which accounting system, which sheets already exist (categories in `CONNECTIONS.md`) — and record one source and one feed state per measurable:

- **CONNECTED** — the data comes from that system today (export, sheet, or read). Name the path.
- **MANUAL** — name the seat owner who enters it and the cadence (e.g., "enters Mondays").
- **DARK** — the source cannot produce the number yet. Name the **dependency** (what has to happen first) and the **Rock or event that unblocks it**, in the row itself.

A measurable that maps to nothing the company runs is flagged **now, at setup**: the team picks a different measurable, names a manual count, or carries it DARK with the dependency stated. It is never left to surface as a "No data" cell in week 1.

#### Step 5: Update the File

Add the row to `data/scorecard/metrics.md`, including its type, source, and feed state. Show the diff before writing; write only after approval.

---

### Mode: Log Weekly (with the Explainer)

Use to record this week's numbers. **This mode always ends with the Explainer (Step 5).** A week logged without explanations is unfinished.

#### Step 1: Determine the Week

Use the week the user names, otherwise the current ISO week. If `data/scorecard/weeks/YYYY-WNN.md` already exists, ask: "Week NN already has entries. Update it, or is this a different week?"

#### Step 2: Read Definitions

Read `data/scorecard/metrics.md` for the measurables, goals, and definitions.

#### Step 3: Collect Values

For each measurable, get the value — from the user, or from the source its row in `metrics.md` names, by the path its feed state describes. Apply the written definition exactly; do not improvise a counting method. Check the actual against the measurable's type as it arrives: a ratio offered for a `count` measurable is rejected on the spot, with the reason stated and the correct form asked for (the count itself, or retype the measurable as `parts`). Never silently skip a measurable and never invent a value. Two named states cover the honest gaps:

- **Value not recorded** → record the actual as **MISSING**. The week can be drafted, but it cannot be closed, and the draft says so.
- **Source cannot produce the number yet** (the row's feed state is DARK) → record the actual as **DARK**, copy the dependency onto the week file's Waiting On line, and exclude the row from the week's rollup. Never write "No data" — that phrase hides exactly the information the team needs.

#### Step 4: Calculate Status and Write the Draft Entry

Status is mechanical and it is yours to compute, never the user's to type: actual vs. the weekly goal → `on_track` or `off_track` (`missing`, `dark`, or `report` where those states apply). The user does not get to override status by opinion; if the goal itself is wrong, that's a Define conversation, not a logging edit.

Build the weekly file from `templates/scorecard-week.md`:

| Measurable | Owner | Goal | Actual | Status |
|------------|-------|------|--------|--------|
| Guest msgs answered ≤1 hr | [Owner] | 95% | 88% | off_track |

Then complete the two mechanical sections before showing the draft:

- **Issues Dropped This Week:** one entry per off-track measurable — name, actual vs. goal. This list is generated, not curated: if a number missed, it is on the list. (The 3-consecutive-weeks escalation to a drafted Issue file still applies on top of it.)
- **Waiting On:** one line per DARK measurable, with its dependency and unblocking Rock, copied from `metrics.md`.

If any row is MISSING, the draft is labeled **not closable** at the top, naming the missing rows.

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

List the off-track measurables (the same list written into the week file's Issues Dropped section) and note: "These drop to the Issues List in the L10." Name any MISSING rows and what blocks them, and any DARK rows and what they are waiting on. For any measurable at 3 consecutive off-track weeks, run Escalation (below).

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

### Mode: Self-Check

Use at the end of setup, from the second logged week onward, and any time the user asks. Read `data/scorecard/metrics.md`, the latest week file in `data/scorecard/weeks/`, and `data/vision.md`, and run these six checks mechanically. Report every failure out loud, naming the row — a check that passes silently is fine; a failure never is. The week being checked counts as week 1 if it is the first week ever logged; the goal check (3) applies its grace accordingly.

1. **Status surfaced.** Compute every measurable's status from goal vs. actual yourself. Any measurable that computes off track must be recorded `off_track` in the week file **and** listed in its Issues Dropped section. An off-track number recorded as anything else — or with no status recorded at all — fails, naming each row with its actual vs. goal.
2. **No missing actuals.** Any row in a logged week with an empty actual fails as MISSING (rows declared DARK are excepted — they carry the DARK state instead). A week with a MISSING row cannot be closed.
3. **Goals and types.** Past the first logged week, any measurable with no goal fails, naming the row and its owner (a goal of `report` is a declaration, not a gap). Any actual recorded as a ratio in a `count` field fails, with the fix stated: record the count, or retype the measurable as `parts`.
4. **Feeds and dark rows.** Any measurable with no source named fails as unmapped. Any week value that reads "No data" (or a similar placeholder) on a row that has not declared DARK fails: the row must declare DARK with its dependency named and its unblocking Rock linked, or produce the number. A row declared DARK with no dependency named also fails.
5. **Goal sanity (warning only).** A `percent` measurable with a goal of 100% whose weekly count is small (fewer than ~20 events behind the percent, when the count is known) earns the warning: one miss makes the whole week off track. State the starter default if one exists, record that the warning was shown, and leave the goal exactly as the team set it.
6. **Fact conflicts.** Take the measurable facts stated in the V/TO's 1-Year Plan as canonical. Scan the rest of the data files for the same fact restated with a different value. Any disagreement fails, naming the fact, the canonical value, and the restated value — the team reconciles to the canonical value before Rocks are set against it.

Close with the count: "Self-check: N flags" (or "Self-check: clean"). A clean self-check on a fresh starter means the scorecard cannot close a week with a blank, unmapped, or silently dark measurable — that is the point of the exercise.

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
