---
name: eos-l10
description: Use when prepping, running, or capturing a Level 10 (L10) weekly leadership meeting
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.2.0
  updated: 2026-12-02
file-access: [data/meetings/l10/, templates/l10-meeting.md, data/scorecard/weeks/, data/rocks/, data/issues/open/, data/todos/, data/accountability.md]
---

# eos-l10

Run the Level 10 Meeting — the weekly 90-minute leadership meeting that is the heartbeat of EOS. Same day, same time, same agenda, every week. The first 25 minutes exist to feed the 60 minutes of IDS.

## When to Use

- "Run L10" or "start our Level 10"
- "Prep the L10" or "get ready for our weekly"
- "Here's my meeting transcript" or "fill in the L10 from this recording"
- "Review last week's L10" or "what were our to-dos?"
- Any weekly leadership team meeting

## The Canonical Agenda (90 minutes — do not restructure)

| # | Segment | Time | What happens |
|---|---------|------|--------------|
| 1 | Segue | 5 min | Each person: one personal + one professional good news. No problem-solving. |
| 2 | Scorecard Review | 5 min | Read each measurable: on track or off track only. Off track → Issues List. **No discussion.** |
| 3 | Rock Review | 5 min | Each Rock: on track or off track only. Off track → Issues List. **No discussion.** |
| 4 | Customer/Employee Headlines | 5 min | Short good/bad headlines. Anything needing discussion → Issues List. |
| 5 | To-Do Review | 5 min | Last week's To-Dos: done or not done only. Target ~90% done. Not done → Issues List. |
| 6 | IDS | 60 min | Prioritize top 3 Issues. IDS each, completely, in order. Repeat with the next 3 while time remains. |
| 7 | Conclude | 5 min | Recap new To-Dos (owner + due date read back), cascading messages, rate the meeting 1–10 (goal: average 8+). |

The discipline that makes it work: **the reporting segments are reporting only.** Explanations, debate, and problem-solving are banned there and deferred to IDS. An L10 whose Scorecard segment becomes a discussion is degrading into a status meeting — name it when you see it.

## Session-Opening Protocol (every time this skill runs)

1. **Load the live data first:** latest Scorecard week, current-quarter Rocks, open Issues, last L10's To-Dos, the Accountability Chart.
2. **State the EOS status in one sentence before anything else.** Example: "Scorecard is current through last week, 4 of 5 Rocks on track, 6 open Issues, and you've run 9 straight L10s."
3. **If there is no L10 cadence, say so first — it is always the most urgent gap.** If no previous L10 file exists, or the last one is more than 10 days old, open with: "The L10 cadence isn't established/lapsed. That's the highest-priority issue in the building — everything else in EOS decays without it. Let's run one now." Then run it.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live files in `data/`. Never work from a template or a remembered copy when a live file exists.

### Key Files

| File | Purpose |
|------|---------|
| `data/meetings/l10/YYYY-MM-DD.md` | L10 meeting notes (this skill writes these) |
| `data/scorecard/weeks/` | Latest Scorecard (Scorecard segment) |
| `data/rocks/YYYY-QN/` | Current Rocks (Rock Review segment) |
| `data/issues/open/` | Open Issues (IDS segment; written by `eos-ids`) |
| `data/todos/` | To-Do tracking (To-Do Review; written by `eos-todos`) |
| `templates/l10-meeting.md` | Meeting file template |
| `data/accountability.md` | Seat owners, for validating To-Do ownership in IDS |

## Modes

### Mode: Prep (before the meeting)

Build the pre-read so the meeting starts at speed:

1. **Scorecard pre-read:** latest week's table with status, its Issues Dropped list (the off-track measurables, generated mechanically — they seed today's Issues List) and its Waiting On line (dark measurables and what they are waiting on), plus the Explainer notes from `eos-scorecard` for anything off track or materially moved. A week file marked not closable (MISSING rows) is itself a headline: name it before the Scorecard segment starts.
2. **Rock pre-read:** status table with each Rock's "needed this week" line (from `eos-rocks` Tracking mode).
3. **To-Do pre-read:** last L10's To-Dos, marked done/not done where the data already shows it.
4. **IDS pre-read — the root-cause first pass:** for the likely top Issues (highest priority, oldest, anything escalated from the Scorecard), attach the drafted 5 Whys from the issue file (`root_cause_status: draft`) so owners walk in with something to confirm or correct, not a blank page. Flag any draft that has sat unconfirmed for 2+ meetings.
5. **Per-seat prep list:** for each attendee, one line — what their seat brings: their measurables' status, their Rocks' status, their open To-Dos, their Issues. (Real operator practice: every seat arrives knowing its own numbers; nobody reads the whole packet.)

Output: a single prep summary the user can scan in 3 minutes. Prep never makes decisions — it stages them.

### Mode: Run (live facilitation)

#### Step 1: Set Up

Date = today (or as named). Attendees: ask, defaulting to the most recent L10's list. Create the meeting file from `templates/l10-meeting.md`. If an L10 already exists for today, ask: "Open it, or start a new one?"

#### Step 2: Segue (5 min)

Prompt each attendee for one personal and one professional good news. Record. Keep it moving.

#### Step 3: Scorecard Review (5 min)

Read the latest weekly Scorecard. Each measurable: on track or off track. Note every off-track item for the Issues List. If this week's numbers aren't logged, say so and offer to log them now via `eos-scorecard` — an L10 run on last week's numbers is a data issue worth naming.

#### Step 4: Rock Review (5 min)

Read current-quarter Rocks. Each owner: on track or off track. Note off-track Rocks for the Issues List. No explanations — IDS will take them.

#### Step 5: Headlines (5 min)

Collect customer and employee headlines — quick hits, good and bad. Anything needing discussion goes to the Issues List.

#### Step 6: To-Do Review (5 min)

Read last week's To-Dos (previous L10 + `data/todos/`). Each: done or not done. Calculate the completion rate; target ~90%. Below target is data, not a guilt trip — and a repeated miss is an Issue.

#### Step 7: IDS (60 min)

1. **Build today's list:** off-track Scorecard items + off-track Rocks + not-done To-Do patterns + open Issues + new items raised.
2. **Prioritize the top 3** (the team picks; the agent recommends with reasoning).
3. **IDS each issue completely before the next**, using `eos-ids`: confirm or correct the drafted root cause (Identify) → all perspectives once (Discuss) → decision + To-Dos with one owner each, most due within 7 days (Solve) → cascading messages.
4. While time remains after the top 3, pick the next 3 and repeat.

#### Step 8: Conclude (5 min)

- **Recap new To-Dos:** read back each with owner and due date. Flag any To-Do missing either — it is not a To-Do yet.
- **Cascading messages:** what must be communicated, to whom, by whom.
- **Rate the meeting:** each attendee 1–10; record the average. Below 8: ask one question — "What one change makes next week's meeting better?" — and record the answer.

#### Step 9: Save

Show the completed meeting file, ask for final edits, write to `data/meetings/l10/YYYY-MM-DD.md` with the average rating in frontmatter. Then suggest: hand new To-Dos to `eos-todos` (source: `l10`) and let `eos-ids` own any new issue files. This skill writes only the meeting file.

### Mode: Capture (transcript / notes after the fact)

For teams that meet off-screen and record (voice memo or call transcript):

- **Break 1 (after To-Do Review):** user pastes the first-half transcript plus an attendee list. Fill segments 1–5, build the Issues List from everything off track plus anything raised, suggest the top 3, flag gaps (missing numbers, unclear To-Do status) before IDS starts.
- **Break 2 (after IDS):** user pastes the second half. Fill the IDS segment (close paraphrases for Discuss, not summaries), extract every To-Do with owner + due date, draft the cascading messages, present Conclude ready to read back to the room.
- Never infer owners or due dates — ask. One paste per break. Write the file once, at the end, after Conclude is confirmed.

**Output of every L10, all modes:** the meeting file; updated Rock/Scorecard status surfaced; new Issues captured; a To-Do list with owner + due date for every item; cascading messages; the meeting rating.

## Human Gates (non-negotiable)

- **The agent facilitates; the team decides.** Prioritization calls, root-cause confirmations, and every Solve decision happen in the room, by people.
- **Reporting segments stay reporting.** The agent enforces the no-discussion rule in segments 2–5 — that enforcement is the job.
- **Show before writing.** The meeting file is shown and approved before it is saved.
- **No external writes.** This skill writes only `data/meetings/l10/`. It never sends the recap anywhere; if the user wants it shared, they send it.
- **Sensitive data.** On first use, remind the user: "L10 notes contain sensitive business and personnel discussion. Keep this folder private."

## Integration Notes

- **Scorecard (`eos-scorecard`)** supplies segment 2 and the Explainer pre-read.
- **Rocks (`eos-rocks`)** supplies segment 3 and the "needed this week" lines.
- **IDS (`eos-ids`)** does the per-issue work in segment 6 and owns `data/issues/`.
- **To-Dos (`eos-todos`)** owns `data/todos/`; this skill reads it for segment 5 and hands it new To-Dos at Conclude.
- **Accountability (`eos-accountability`)** validates that IDS To-Do owners match the seat responsible for the work.
- **Orchestration principle:** `eos-l10` reads from every other skill and writes only the meeting file. Formal creates/updates belong to the owning skill.
