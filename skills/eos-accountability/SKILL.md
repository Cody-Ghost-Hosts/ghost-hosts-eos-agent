---
name: eos-accountability
description: Use when viewing, updating, or auditing the Accountability Chart — seats, owners, and the five roles per seat
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.2.0
  updated: 2026-12-02
file-access: [data/accountability.md, templates/accountability.md, data/people/]
---

# eos-accountability

Manage the Accountability Chart — who is accountable for what. Structure first, names last: build the seats the company needs, give each seat ~5 major roles, then put exactly one name on each seat.

## When to Use

- "Show the accountability chart" or "who owns what?"
- "Add a seat" / "change who owns this seat" / "update the roles for [seat]"
- "Audit the chart" or "check for gaps" / "are there any empty seats?"
- "How many seats does [person] own?"
- Any discussion of structure, seat ownership, or role clarity

## The Canonical Rules (do not soften these)

- **An Accountability Chart is not an org chart.** An org chart shows who reports to whom. This chart shows who is *accountable for what* — functions and outcomes, not titles and hierarchy.
- **Structure first, names last.** Design the seats the company needs for its next stage (Visionary and Integrator at the top, then typically Sales/Marketing, Operations, Finance — plus whatever the business actually runs on), define each seat's roles, and only then assign people.
- **Exactly one owner per seat.** Never "the team," never two names. A person *may* own multiple seats — common in smaller companies — but it must be explicit on the chart, never assumed.
- **~5 major roles per seat.** The five things that seat is accountable for. Fewer means the seat is vague; many more means it's two seats.
- **Owners for everything else come from here.** Scorecard measurables and Rocks are owned by whoever owns the relevant seat. A number or Rock with no seat that owns it is a structure problem, surfaced — not quietly assigned to whoever is nearby.
- **GWC is the seat-fit test.** For the person in a seat: do they **G**et it (understand the seat), **W**ant it (genuinely want the work), and have the **C**apacity to do it? A "No" on any one means wrong seat or wrong person — a structural problem to solve, not a motivation problem to coach. **Recording a GWC judgment is a human act** (see Human Gates): the agent records what the leadership team concludes; it never renders the judgment itself.
- **Review the chart quarterly.** Structure that fit at 40 units does not fit at 60.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live `data/accountability.md`, never the template, when the live file exists.

### Key Files

| File | Purpose |
|------|---------|
| `data/accountability.md` | The Accountability Chart (only this skill writes it) |
| `templates/accountability.md` | Template for a new chart (setup only) |
| `data/people/` | Person files, cross-referenced in Audit mode |

### Chart Format

A single markdown file: a `## CompanyName` heading with a `*Last updated: YYYY-MM-DD*` line, a How to Use section (preserve it during edits), then one `## SeatName` section per seat with `**Owner:** Name` (or `[Name]` if unfilled) and a numbered 5-row roles table. Seat order implies hierarchy: Visionary and Integrator first, functional seats after.

## Process

### Mode: View

Read the chart, extract each seat (title, owner, role count), and display it hierarchically:

```
Accountability Chart — Acme Stays
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Last updated: 2026-11-15

  Visionary                Jordan Lee      5/5 roles
  Integrator               Sam Ortiz       5/5 roles
  ├── Sales/Marketing      Sam Ortiz       5/5 roles
  ├── Operations           Priya Nair      5/5 roles
  └── Finance              (empty)         0/5 roles

Summary: 5 seats | 4 filled | 1 empty
```

Show a seat's full role table when asked.

### Mode: Update

- **Add seat:** collect title, owner (or leave empty as a known gap), 5 roles, and position in the hierarchy. Check for a duplicate title first. Show the new seat in full format; get approval; insert it; update the Last updated date.
- **Modify seat:** select by title or owner → show current state → collect changes (owner / roles by number / title) → show a before/after diff → approval → write → update the date.
- **Remove seat:** show the seat in full and warn: "Removing this seat means this function has no accountable owner." If it has an owner, name the consequence for them. Confirm explicitly before writing.

**Every write in this mode shows the complete diff first.** The chart affects everyone in the company; there are no quick edits.

### Mode: Audit

1. **Structural checks per seat:** has an owner (not `[Name]`/blank); has exactly 5 non-placeholder roles; no `[Key responsibility]` placeholders left; chart updated within 180 days.
2. **Cross-reference `data/people/`:** owner on the chart with no person file → flag; person file naming a seat that doesn't exist → flag; near-miss name mismatches → flag for confirmation (match case-insensitively, first name only when the full name clearly matches).
3. **Load check:** list multi-seat owners ("Sam Ortiz owns 2 seats: Integrator, Sales/Marketing — confirm capacity is real, not default") and every empty seat ("Finance has no owner — this is a gap: hire, reassign, or consciously carry it").
4. **Ownership-coverage check:** scan Scorecard measurables and current Rocks for any whose owner doesn't match the seat that should own them, and flag each mismatch.
5. **Report** in a table with a suggested fix per finding. Fixes are suggestions; the user runs Update mode to apply them.

## Human Gates (non-negotiable)

- **People decisions are human decisions.** The agent never evaluates a person's Core Values fit, never renders a GWC judgment, never recommends hiring, firing, moving, or exiting a person. It records the leadership team's conclusions in the chart and person files when told to, structures the conversation, and surfaces the data (missed numbers, recurring issues) the humans judge from.
- **Show before writing.** No chart change without a complete visible diff and explicit approval.
- **No external writes.** This skill writes only `data/accountability.md`.
- **Sensitive data.** On first use, remind the user: "The Accountability Chart is sensitive organizational information. Keep this folder private."

## Integration Notes

- **Scorecard (`eos-scorecard`)** and **Rocks (`eos-rocks`)** read this chart to validate owners against seats.
- **L10 (`eos-l10`)** reads it to validate IDS To-Do owners.
- **V/TO (`eos-vto`)** Setup mode seeds this file; this skill owns it thereafter.
- **Read-only principle:** only `eos-accountability` writes to `data/accountability.md`. Other skills read it.
