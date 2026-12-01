---
name: eos-todos
description: Use when creating, listing, completing, or reviewing To-Dos — the 7-day actions that come out of L10s, IDS, and quarterly sessions
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.1.0
  updated: 2026-12-01
file-access: [data/todos/, templates/todo.md]
---

# eos-todos

Track To-Dos — the concrete actions that bridge meetings and execution. Every To-Do has one owner, one due date, and a source. EOS teams target **90%+ of To-Dos done each week**, reviewed in the L10.

## When to Use

- "Show my to-dos" or "what's open?"
- "Create a to-do" or "add a to-do for [person]"
- "Mark [to-do] done"
- "To-do review" or "what's our completion rate?"
- "What's overdue?"
- Any time someone commits to a concrete action with a deadline

## The Rules

- **One owner, one due date, no exceptions.** Not "the team," not "TBD," not "sometime." If nobody will own it, it is not a To-Do — it is a wish.
- **To-Dos are 7-day actions.** Most are due within 7 days of creation. If the due date is more than 14 days out, or the work describes a big initiative, it is probably a Rock — say so and point to `eos-rocks`.
- **Done is binary.** A To-Do is `open` or `complete`. No partial credit, no "90% done."
- **Never delete a To-Do file.** Completed To-Dos are the audit trail behind the completion rate.
- **The source is immutable.** `l10`, `ids`, `quarterly`, or `adhoc` — set at creation, never changed.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live files in `data/todos/`.

### Key Files

| File | Purpose |
|------|---------|
| `data/todos/` | One markdown file per To-Do |
| `templates/todo.md` | Template for new To-Do files |

### To-Do File Format

```yaml
id: todo-001
title: "Send revised proposal to Acme"
owner: "brad"
due: "2026-02-20"
status: open           # open | complete
source: l10            # l10 | ids | quarterly | adhoc
created: "2026-02-13"
completed_on: ""       # filled when status → complete
```

**File naming:** `todo-NNN-slug.md` (slug: lowercase, spaces → hyphens, special characters removed, max 50 chars). **IDs are globally sequential and never reused** — scan all existing files, take the highest, increment, even if files were deleted in the past.

**Overdue** is computed at display time (`status: open` and `due` before today), never stored as a status.

## Process

### Mode: List

Read all files in `data/todos/`, default to `status: open` (include complete only when asked). Group by owner, sorted by due date, with days remaining or days overdue:

```
Open To-Dos (7 total, 2 overdue)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Brad (3):
  todo-007  Review hiring pipeline     due Feb 18    1 day left
  todo-001  Update onboarding doc      due Feb 10    ⚠️ 4 days overdue

Summary: 7 open | 2 overdue | 3 owners
```

Flag any To-Do 30+ days overdue: it should be dropped or recommitted with a new date in the next L10 — zombie To-Dos corrupt the completion rate and everyone's trust in the list. If one owner carries 10+ open To-Dos, warn about overload.

### Mode: Create

1. Collect: **title** (short, action-oriented), **owner** (one person), **due date** (specific), **source**.
2. Validate: title, owner, and due date are all required — ask for whichever is missing rather than guessing. Due date >14 days out → raise the Rock question (above).
3. Generate the ID, slugify the title, build the file from `templates/todo.md`.
4. **Show the complete file; write only after approval.**
5. Creating several at once (e.g., from an L10 Conclude): collect them all first, show them all, write them all, end with a summary table.

### Mode: Complete

1. List open To-Dos. Accept selection by ID, by title match, or several at once ("all of them" requires a confirmation).
2. For each: update `status: complete`, set `completed_on` to today, append `- YYYY-MM-DD: Completed` to Notes. Show the diff per To-Do; write after approval.
3. Summarize with timing: early, on time, or late — factually, without editorializing about the person.

### Mode: Review

Default period: last 7 days (adjust when the user names a range).

- **Completed in period:** `status: complete` and `completed_on` in range.
- **Overdue in period:** `status: open` and `due` in or before the range.
- **Completion rate = Completed / (Completed + Overdue) × 100**, counting only To-Dos due in or before the period. Target: 90%+.

Report the rate, the completed list, the overdue list, and still-open-not-yet-due items. Then patterns, stated as data:

- Rate below 90% → "Are there too many To-Dos, or is the team overcommitting in the room?"
- One owner well below the team rate → surface the numbers; the conversation about why belongs to the humans.
- A source pattern (e.g., most overdue To-Dos came from IDS) → "Are Solve actions being set with realistic timelines?"
- The same To-Do overdue 2+ weeks → "Do it, drop it, or make it a Rock."

Note when asked about discrepancies: this review counts only `data/todos/`; To-Dos that live only inside old meeting notes are not counted.

## Human Gates (non-negotiable)

- **Show before writing.** No To-Do is created or completed without the user seeing the file/diff and approving.
- **Owners and dates are never inferred.** If a commitment came out of a meeting without a named owner or date, ask — do not fill it in from context.
- **No external writes.** This skill writes only inside `data/todos/`. It never sends reminders or messages to owners; chasing people is a human (or a separate, explicitly approved) act.
- **Sensitive data.** On first use, remind the user: "To-Dos can reference sensitive work and people. Keep this folder private."

## Integration Notes

- **L10 (`eos-l10`)** reads `data/todos/` for its To-Do Review segment and hands this skill the new To-Dos from Conclude with `source: l10`.
- **IDS (`eos-ids`)** hands its Solve actions here with `source: ids`.
- **Quarterly sessions** hand off action items with `source: quarterly`.
- **Read-only principle:** only `eos-todos` writes to `data/todos/`. Other skills read it.
