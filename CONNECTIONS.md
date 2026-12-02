# Connections — Where the Scorecard Numbers Come From

*Every Scorecard measurable names one source system and one feed state in `data/scorecard/metrics.md`. This file is the registry of what those sources are, which measurables each one feeds, and how the data actually moves today. It exists so nobody — operator or agent — ever has to guess where a number comes from, or discovers in week 3 that a number cannot exist yet.*

---

## The honest state of connections in this version

**Connections are named and checked by hand. Nothing is auto-fetched.** In this version, the operator (or their existing tools) supplies the numbers: an export read at week's end, a sheet the owner updates, a figure the seat owner reads off a system and reports. The package's job is to make every one of those paths *explicit* — named source, named feed state, named dependency when a number can't be produced yet — and to check them mechanically in the self-check.

Automatic feeds, where a connector pulls a number from a source system with no human touching it, are a later, per-company step. **No measurable is ever presented as auto-fed until it actually is.** A measurable whose feed is a person reading a screen says MANUAL, and that is a perfectly good state — what is not acceptable is a number with no named source at all.

## Feed states

| State | Meaning |
|-------|---------|
| **CONNECTED** | The data comes from that system today — by export, shared sheet, or a read the operator performs. The path exists and is used. |
| **MANUAL** | A named seat owner enters the number on a named cadence (e.g., "seat owner enters Mondays"). The row in `metrics.md` names the cadence. |
| **DARK** | The source cannot produce the number yet. The row names the **dependency** (what has to happen first) and the **Rock or event that unblocks it**. In the week file the measurable shows **DARK** plus its dependency — never "No data" — appears on the week's Waiting On line, and is excluded from the on/off-track rollup until it lights up. |

## Source categories

Systems are named by category, because the category is what the template needs — the operator writes their actual product's name in their own `metrics.md` at setup. The product names in any company's live file are that company's business, not this template's.

| Category | What it is | Feeds (STR starter measurables) | How the data moves today |
|----------|-----------|--------------------------------|--------------------------|
| **Property management system (PMS)** | The system of record for reservations and properties | #8 New bookings taken (also a source for #7's booked revenue) | Operator export or report read at week's end — MANUAL or CONNECTED |
| **Guest-messaging platform** | Where guest messages and reviews live (may be part of the PMS or separate) | #1 Guest messages answered %, #2 5-star review % | Platform report or export — CONNECTED when the report exists; DARK when guests have not been migrated to the platform yet |
| **Operations platform** | Maintenance and housekeeping task/work-order system | #3 Maintenance tickets open > 7 days, #4 Maintenance tickets closed, #5 Cleans completed on time %, #6 Inspections completed % | Platform counts read or exported weekly — CONNECTED or MANUAL |
| **Pricing / revenue tool** | The tool that tracks booked revenue against pace or prior periods | #7 Revenue vs. goal % | Tool report read weekly — CONNECTED or MANUAL |
| **Accounting system** | The books: statements, cash, closes | #10 Owner statements on schedule, and Cash on Hand if the company tracks it | Seat owner confirms against the close checklist — MANUAL |
| **A named spreadsheet** | A sheet the company already keeps (pipeline tracker, onboarding tracker) | #8 New bookings taken, #9 Onboarding pipeline — properties in progress | Seat owner updates the sheet on a named cadence — MANUAL |
| **Manual entry** | No system holds this number; a person counts it | Any measurable the company defines for itself | The row names who counts it and when; if nobody can count it yet, the row is DARK with the dependency named |

Every STR starter measurable (#1–#10) appears in this table. A company that defines its own measurable maps it to a category here the same way, in its own copy of this file.

## The setup connection check

Before the Scorecard is built, setup walks the operator's actual stack — which PMS, which guest-messaging setup, which operations platform, which pricing tool, which accounting system, which sheets already exist — and maps every starter measurable to a source and a feed state in that pass. Three outcomes are possible per measurable, and all three are fine:

- It maps to a system the company already runs → CONNECTED or MANUAL, and the number flows from week 1.
- It maps, but the source cannot produce it yet (the classic case: the guest-response number lives in a platform guests have not been migrated to) → DARK, dependency named, unblocking Rock linked.
- It cannot be mapped to anything the company runs → flagged **at setup**, in the open — the team decides then: pick a different measurable, name a manual count, or carry it DARK with the dependency stated. What never happens is discovering the gap from a "No data" cell in week 1.

## Keeping this file true

When a company's stack changes — a migration lands, a tool is replaced, a DARK measurable's unblocking Rock completes — the feed states in `metrics.md` and the mapping above are updated in the same pass. The self-check (see the `eos-scorecard` skill) fails any measurable with no source named, and any week value that reads "No data" where the row has not declared DARK with its dependency. If this file and `metrics.md` disagree, `metrics.md` is the live record and this file is stale — fix this file.
