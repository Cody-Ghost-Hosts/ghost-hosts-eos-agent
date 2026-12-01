# Changelog

All notable changes to the Ghost Hosts EOS Agent. Versions follow semantic versioning: the package improves over time, and this file is the visible record of that.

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
