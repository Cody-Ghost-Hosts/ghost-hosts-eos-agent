---
name: eos-vto
description: Use when setting up the EOS Agent for a company, reviewing or updating the Vision/Traction Organizer (V/TO), checking Rock alignment, or running the six-component health check
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.2.0
  updated: 2026-12-02
file-access: [data/vision.md, templates/vision.md, data/accountability.md, data/rocks/, data/scorecard/metrics.md, data/issues/open/, CONNECTIONS.md]
---

# eos-vto

Own the Vision/Traction Organizer — the two-page document that answers the Eight Questions and gives every Rock and every Scorecard number its target. Also owns first-time setup of this package and the six-component health check.

## When to Use

- "Set up the EOS Agent" or "get started" (first run)
- "Review our vision" or "show me the V/TO"
- "Update our core values" / "change our 10-year target" / "update the 3-year picture"
- "Are our Rocks aligned with the 1-Year Plan?"
- "How healthy is our EOS?" or "score our EOS"
- Any strategic-direction conversation

## The V/TO — The Eight Questions

| # | Section | Horizon | Key question |
|---|---------|---------|--------------|
| 1 | Core Values | Permanent | What do we stand for? (3–5, used to hire, reward, and fire) |
| 2 | Core Focus | Permanent | Why do we exist (Purpose/Cause/Passion) and what is our Niche? |
| 3 | 10-Year Target | 10 years | What is the one big long-range goal? |
| 4 | Marketing Strategy | Ongoing | Target Market, Three Uniques, Proven Process, Guarantee |
| 5 | 3-Year Picture | 3 years | Revenue, profit, measurables + what the company looks and feels like |
| 6 | 1-Year Plan | 1 year | Revenue, profit, measurables + 3–7 SMART goals for the year |
| 7 | Quarterly Rocks | 90 days | Managed by `eos-rocks` in `data/rocks/` |
| 8 | Issues List | Long-term | Strategic issues parked for the Quarterly Session |

**The cascade is arithmetic, not inspiration:** the 10-Year Target sets direction → the 3-Year Picture makes it concrete → the 1-Year Plan's 3–7 goals determine what must happen this quarter → Rocks are this quarter's slice. A Rock that cannot trace up this chain does not belong in the quarter. The V/TO is reviewed every Quarterly Session and rebuilt at the Annual.

## Context

### Finding the Data Repository

Search upward from the current directory for the `.eos-agent` marker file. That folder is the repository root; all paths below are relative to it.

If `.eos-agent` is not found, stop and tell the user: "I can't find your EOS data folder. Open the folder where you installed the Ghost Hosts EOS Agent (the one containing the `.eos-agent` file) and try again."

**Live files only.** Always read the live `data/vision.md`. Never work from `templates/vision.md` or a remembered copy when the live file exists — the template is a starting shape, not the company's vision.

### Key Files

| File | Purpose |
|------|---------|
| `data/vision.md` | The live V/TO (source of truth; only this skill writes it) |
| `templates/vision.md` | Template structure (reference and setup only) |
| `data/accountability.md` | Who owns what (alignment reference) |
| `data/rocks/` | Current Rocks (alignment checks) |

## Process

### Mode: Setup (first run)

Use when `data/vision.md` doesn't exist yet or is still the blank template. Keep it under 10 minutes — four questions, then seed the files:

1. **Company name?**
2. **Who is on the leadership team?** (names — these seed the Accountability Chart seats)
3. **What day and time is your weekly L10?** (If "we don't have one," that is the first thing this system will fix — propose a slot and record the decision as pending the owner's confirmation.)
4. **Which quarter are we in, and has the team set Rocks for it?**

Then: create `data/vision.md` and `data/accountability.md` from the templates with the company name filled in, create the current quarter's `data/rocks/YYYY-QN/` folder, and — if the company is a short-term rental operator — offer the STR starter Scorecard and example Rocks from `starters/` as the starting draft for `data/scorecard/metrics.md`.

**Then run the connection check before setup ends** (whenever a Scorecard was seeded or defined): walk the company's actual stack with the operator — which property management system, which guest-messaging setup, which operations platform, which pricing tool, which accounting system, which sheets already exist (categories in `CONNECTIONS.md`) — and record one source and one feed state (CONNECTED, MANUAL with a cadence, or DARK with its dependency and unblocking Rock named) for every measurable in `data/scorecard/metrics.md`. A measurable that maps to nothing the company runs is flagged in this conversation, while it is still cheap: the team picks a different measurable, names a manual count, or carries it DARK with the dependency stated. Setup is not complete while a seeded measurable has no source named.

End setup by stating the honest status in one sentence and the single next step: usually "Your next step is a working session to draft the V/TO — the agent can draft it from your answers and notes, and the team makes it real." **Setup never invents a vision.** Empty sections stay visibly empty until the humans fill them.

**Closing step — offer registration, once.** After the status sentence, ask one question: "Want to register this install with Ghost Hosts? It's optional — it's how they know you're running the package and can send update notices." If yes, give them the form link (https://github.com/Cody-Ghost-Hosts/ghost-hosts-eos-agent/issues/new?template=register-install.yml) and tell them the version to enter — read it from the `VERSION` file. If no, or if they skip it, drop it completely: never ask again in any later session, and never record, store, or transmit anything about the install yourself. The agent registers nothing; the human fills in the form, or doesn't.

### Mode: Review or Update

1. Read `data/vision.md`. Summarize: company, last updated, one line per section.
2. Route the request: full review (display and discuss), section update (jump to that section), or a specific question (answer from the live document).
3. For updates: show the current content → discuss → draft the change → **show the before/after diff** → get explicit approval → write → update the "Last updated" date.
4. One section at a time. Respect the horizons: Core Values and Core Focus change rarely (annually at most); the 3-Year Picture and 1-Year Plan are Quarterly/Annual work.
5. **The 1-Year Plan's measurables are canonical facts.** A number stated there (units under management, say) is the single source of truth for that fact across the whole data folder. Other files reference it; they never restate it with their own value. If you find a restatement that disagrees while working, name it as a conflict for the team to reconcile here — the Scorecard self-check flags these mechanically, and Rocks are not set against a conflicted fact until it is resolved.
6. After a 1-Year Plan or Core Focus change, proactively offer a Rock alignment check.

### Mode: Alignment Check

1. Read the 1-Year Plan from `data/vision.md`; read all current-quarter Rocks.
2. Report plainly:

```
Alignment Check:
- 4/5 Rocks trace to a 1-Year Plan goal ✓
- Rock "Build mobile app" traces to no 1-Year goal ⚠️
- 1-Year goal "Expand to 3 new markets" has no supporting Rock ⚠️
```

3. Misalignment is information, not an error to fix silently. The team decides: change the Rock, change the Plan, or accept the gap knowingly — and the decision gets recorded.

### Mode: Health Check (Six-Component Diagnostic)

Score the business on whether each component is actually in place. For each, the test is behavioral, not aspirational:

| Component | In place when… |
|-----------|----------------|
| Vision | Everyone can state the V/TO's direction and it was shared with the whole company |
| People | Accountability Chart is current; every seat has one owner; right people in right seats is actively managed |
| Data | A Scorecard of 5–15 weekly measurables exists, is current, and is reviewed weekly |
| Issues | Issues are captured on a list and IDS'd weekly; issues die instead of recurring |
| Process | The 6–10 core processes are named and documented at the 20/80 level |
| Traction | Rocks are set quarterly, reviewed weekly, and the L10 runs every week without fail |

**Always report all three:** the current score (X/6 components in place), the failing components by name, and the next action for each failing one. Verify against the data files where you can (e.g., check the latest L10 date and Scorecard week yourself rather than asking). The lowest component is the constraint — recommend strengthening it first. A missing L10 cadence outranks everything: no pulse, no system.

## Human Gates (non-negotiable)

- **Vision belongs to the humans.** Core Values, Core Focus, and targets are leadership decisions. The agent drafts from the team's own words and session notes; it never authors a vision and presents it as the company's.
- **Show before writing.** No change to `data/vision.md` without a visible diff and explicit approval.
- **No external writes.** This skill writes only `data/vision.md` (and, in Setup mode, the seed files named there).
- **Sensitive data.** On first use, remind the user: "The V/TO is your strategy on two pages. Keep this folder private."

## Integration Notes

- **Rocks (`eos-rocks`)** reads the 1-Year Plan from the live V/TO for every alignment check.
- **IDS (`eos-ids`)** parks long-term/strategic issues in the V/TO's Issues List section for the Quarterly Session.
- **Accountability (`eos-accountability`)** is seeded in Setup mode and owns `data/accountability.md` thereafter.
- **Write principle:** only `eos-vto` writes to `data/vision.md`. Other skills read it.
