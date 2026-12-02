# Changelog

All notable changes to the Ghost Hosts EOS Agent. Versions follow semantic versioning: the package improves over time, and this file is the visible record of that.

## [1.2.0] — 2026-12-02

*Built from the first live install's field review: an operator ran v1.1.0 for a real week, and every change below answers a specific thing that week exposed. The data contract gains columns and states; it does not change shape, and no client data is in this release — the field case behind it is anonymized to seats and system categories.*

### Added
- **Data guards on the Scorecard** (in `eos-scorecard`, the templates, and the STR starter):
  - **Computed status.** The agent calculates on/off track from goal vs. actual; a status is never accepted as typed text, and a recorded status that disagrees with the computed one is flagged. Every off-track measurable is written into the week file's new **Issues Dropped This Week** section automatically, the week it misses (the 3-consecutive-weeks escalation to a drafted Issue is unchanged, on top of it).
  - **No silent blanks.** An unrecorded actual is the named state **MISSING** and blocks the week from closing; a number whose source cannot produce it yet is **DARK** — shown as DARK with its dependency, listed on the week's new **Waiting On** line, and excluded from the rollup. "No data" is no longer a state anything is allowed to be in.
  - **Typed measurables.** Every measurable declares `count`, `percent`, `currency`, `yes/no`, or `parts` (numerator + denominator stored, displayed computed). A ratio typed into a count field is rejected with the reason stated.
  - **Goals required from week 2**, with a one-week calibration grace; flow counts declare `report` instead.
  - **Goal sanity warning.** A percent goal of 100% on a small weekly count earns a plain warning at setup (starter default shown, warning recorded as shown); the team's number stands.
  - **One source of truth per fact.** The V/TO's 1-Year Plan measurables are canonical; other files reference them, and a restatement that disagrees is flagged as a conflict to reconcile before Rocks are set against it.
- **Connections registry** (`CONNECTIONS.md`): every measurable names a source system (by category — property management system, guest-messaging platform, operations platform, pricing tool, accounting system, a named spreadsheet, manual entry) and a feed state: CONNECTED, MANUAL (named owner, named cadence), or DARK (dependency named, unblocking Rock linked). Setup in `eos-vto` now ends with a **connection check** over the operator's actual stack, so an unmappable measurable is decided at setup instead of discovered in week 1. Stated plainly in the file: connections in this version are named and checked by hand — nothing is auto-fetched, and no measurable is presented as auto-fed until it is.
- **Self-check mode** in `eos-scorecard`: six mechanical checks (status surfaced, no missing actuals, goals and types, feeds and dark rows, goal sanity, fact conflicts), each failing loud with the row named. `INSTALL.md`'s self-check gains two questions that prove the guards and the registry are loaded.
- The L10 pre-read now carries the week file's Issues Dropped list and Waiting On line, and names a not-closable week as a headline.

### Notes
- Everything in this release ships as template material — skill instructions, templates, and registry documents that the operator's own AI tool reads and applies inside their own setup. There is no hosted component and no runtime dependency on Ghost Hosts infrastructure, same as every prior release.

## [1.1.0] — 2026-12-01

### Added
- **Repo map** (`REPO-MAP.md`): the whole package mapped in one file — every directory and key file, the per-skill read/write table for the data layer, the install → setup → weekly cycle → quarter-end flow, and the integration points for other tools (skill frontmatter standard, markdown + YAML data contracts per file type, the `.eos-agent` marker, the `VERSION` file). Linked from the README.
- **Opt-in install registration**: a GitHub issue form (`.github/ISSUE_TEMPLATE/register-install.yml`, "Register your install") so operators can tell Ghost Hosts they're running the package — name, company, optional unit count, package version, optional plans, and an explicit consent checkbox for being listed and contacted about updates. `REGISTRY.md` states the deal plainly: registration is optional, it is how Ghost Hosts knows who is running the package, and **the package itself collects and sends nothing** — no telemetry, no phone-home code, no tracking scripts.
- `INSTALL.md` gains the optional final step ("Register your install"), and the setup interview in `eos-vto` now closes by offering registration once — the agent asks once, never nags, and records nothing itself.

## [1.0.0] — 2026-12-01

First release. Built by Get Ghost Hosts LLC.

### Added
- Seven skills: `eos-vto`, `eos-accountability`, `eos-scorecard`, `eos-rocks`, `eos-l10`, `eos-ids`, `eos-todos` — the full weekly/quarterly EOS machinery for a leadership team.
- **The Explainer** (in `eos-scorecard`): every logged week carries plain-English explanations of what moved — Fact vs. Hypothesis, labeled — for the owner to confirm or correct.
- **Root-cause first pass** (in `eos-ids`, surfaced by `eos-l10` Prep and `eos-scorecard` Escalation): off-track items arrive at the L10 with a drafted 5 Whys, marked DRAFT until a human confirms it.
- **Rock "needed this week" tracking** (in `eos-rocks` and the L10 Rock Review): every Rock names the one thing that moves it forward this week, every week.
- **Session-opening protocol** (in `eos-l10`): load live data, state EOS status in one sentence, name a missing L10 cadence as the most urgent gap.
- **Six-component health check** (in `eos-vto`): score, failing components, and next action for each — verified against the data files, not self-reported.
- STR starter content: `starters/str-scorecard.md` (10 measurables, seats as owners) and `starters/str-example-rocks.md` (a worked quarter of five Rocks, including onboarding systematization).
- Seed `data/` structure, 8 templates, `setup.sh` (Claude Code installer, tested), and a non-developer `INSTALL.md` with a 3-question self-check.
- Human gates written into every skill: show-before-write, no agent-committed Rocks, no agent-made Solve decisions, no agent people/GWC judgments, no writes to external systems.

### Adapted from CEOS (Brad Feld, MIT)
- Skill structure, workflow text, templates, and the markdown + YAML frontmatter data model originate in CEOS (https://github.com/bradfeld/ceos) and were adapted: skills renamed `ceos-*` → `eos-*`, repository marker `.ceos` → `.eos-agent`, setup reworked from an interactive shell init into an agent-led 4-question interview plus optional `setup.sh`.

### Canonical corrections applied (EOS Worldwide method over upstream text)
- Scorecard: weekly goal is **one number, not a range**; every measurable carries a **written definition**; escalation at **3 consecutive off-track weeks** is mechanical (drafted Issue), not a suggestion; binary status reaffirmed — **no yellow**.
- Rocks: company/team cap **3–7** with an explicit **per-person load flag (~3)**; **BAU test** and **To-Do test** added to setting; three distinct scoring outcomes — **complete / not_done / dropped** — kept separate; Rocks must **trace to a 1-Year Plan goal** (trace field added to the template).
- IDS: **three Issues Lists** distinguished (long-term items route to the V/TO list, not the weekly L10); **top-3 prioritization** with solve-completely-in-order discipline; Solve output requires **cascading messages**; Solve To-Dos **most due within 7 days** (upstream said 1–2 weeks); "Who, Who, One Sentence" tee-up added.
- V/TO: Core Values corrected to **3–5**; 3-Year Picture and 1-Year Plan carry future dates and measurables per the canonical Eight Questions.
- L10: reporting segments carry an explicit **no-discussion rule** enforced by the facilitator; modes named Prep / Run / Capture.

### Patterns adopted from other open projects (structure/craft only — see NOTICE.md)
- Frontmatter standard (`license` + `metadata`) and multi-path install documentation — from company-os (Alireza Rezvani, MIT).
- Six-component diagnostic scoring and "when to use / when not" fit framing — from traction-eos (Wondel.ai, MIT).
- Session-opening status statement, named workflows, per-workflow output specs, live-document-over-reference rule — from the eos-implementer skill built for H&J Fence Supply.
- Prep / Run / Capture mode naming for meetings — from eos-level10 (tarsly/mbg-library).
