# Repo Map — Ghost Hosts EOS Agent

*The map of this package: what every piece is, who reads and writes what, how the weekly cycle flows, and how other tools plug in. If you're an operator, you don't need this file — see `INSTALL.md`. If you're a developer, an agent, or a future maintainer, start here.*

---

## The whole package at a glance

```
ghost-hosts-eos-agent/
├── README.md            What this is, who it's for, the design principles
├── REPO-MAP.md          This file
├── INSTALL.md           Non-developer install (3 paths) + self-check
├── REGISTRY.md          Opt-in install registration — the deal, in plain English
├── CONNECTIONS.md       Connections registry — source categories, feed states, the setup connection check
├── CHANGELOG.md         Visible history of improvements, by version
├── VERSION              Current package version (single line, machine-readable)
├── LICENSE · NOTICE.md  MIT license (Brad Feld + Get Ghost Hosts) and credits
├── .eos-agent           Marker file — identifies a data root (see Integration points)
├── setup.sh             Claude Code installer: copies skills/ into .claude/skills/
│
├── .github/
│   └── ISSUE_TEMPLATE/
│       └── register-install.yml   Opt-in "Register your install" issue form
│
├── skills/              The seven skills — the only "thinking" in the package
│   ├── eos-vto/             Setup interview, V/TO, health check
│   ├── eos-accountability/  Accountability Chart
│   ├── eos-scorecard/       Weekly Scorecard + the Explainer
│   ├── eos-rocks/           Quarterly Rocks
│   ├── eos-l10/             Level 10 Meeting (Prep / Run / Capture)
│   ├── eos-ids/             Issues List + IDS with root-cause first pass
│   └── eos-todos/           7-day To-Dos
│
├── templates/           Blank forms the skills instantiate into data/
│   ├── vision.md · accountability.md · scorecard-metrics.md · scorecard-week.md
│   └── rock.md · issue.md · todo.md · l10-meeting.md
│
├── starters/            Worked starting content (STR operators)
│   ├── str-scorecard.md       10 measurables, owners as seats, written definitions
│   └── str-example-rocks.md   Five worked Rocks traced to a sample 1-Year Plan
│
└── data/                THE COMPANY'S LIVE EOS — the only folder that is theirs
    ├── vision.md              V/TO (Eight Questions)
    ├── accountability.md      Seats, owners, five roles per seat
    ├── scorecard/
    │   ├── metrics.md           Measurable definitions
    │   └── weeks/YYYY-WNN.md    One logged week each, with Explainer notes
    ├── rocks/YYYY-QN/           One file per Rock
    ├── issues/open/ · issues/solved/
    ├── todos/                   One file per To-Do
    ├── meetings/l10/            One file per Level 10 Meeting
    └── people/                  Person files (human-kept)
```

**The one-sentence architecture:** `skills/` hold instructions, `templates/` hold shapes, `starters/` hold examples, and `data/` holds the truth. Skills read across the whole `data/` folder and write only their own file family.

---

## Who reads and writes what

One writer per file family — that's the rule that keeps a single source of truth. Every skill may *read* the files it needs for context; it may *write* only its own.

| Skill | Writes (owns) | Reads for context |
|-------|---------------|-------------------|
| `eos-vto` | `data/vision.md`; in Setup mode, also seeds `data/accountability.md`, `data/rocks/YYYY-QN/`, and (for STR operators) `data/scorecard/metrics.md` from `starters/` | `templates/vision.md`, `data/accountability.md`, `data/rocks/` (alignment checks), `CONNECTIONS.md` (setup connection check) |
| `eos-accountability` | `data/accountability.md` | `templates/accountability.md`, `data/people/` |
| `eos-scorecard` | `data/scorecard/metrics.md`, `data/scorecard/weeks/`; drafts escalation Issues into `data/issues/open/` | `templates/scorecard-metrics.md`, `templates/scorecard-week.md`, `data/accountability.md`, `CONNECTIONS.md`, `data/vision.md` (self-check fact conflicts) |
| `eos-rocks` | `data/rocks/` | `templates/rock.md`, `data/vision.md` (1-Year Plan trace), `data/accountability.md` |
| `eos-l10` | `data/meetings/l10/` | `templates/l10-meeting.md`, `data/scorecard/weeks/`, `data/rocks/`, `data/issues/open/`, `data/todos/`, `data/accountability.md` |
| `eos-ids` | `data/issues/open/`, `data/issues/solved/` | `templates/issue.md`, `data/vision.md` (long-term issues list), `data/todos/` |
| `eos-todos` | `data/todos/` | `templates/todo.md` |

Cross-cutting rules every skill carries in writing: **show before write** (the human approves every change), **the live file wins** over memory or templates, and the **human gates** — the agent never commits a Rock, never makes the Solve decision, never judges a person's fit for a seat, and never writes to any system outside `data/`.

---

## The flow — one quarter of EOS in this package

```
INSTALL (INSTALL.md, Path A/B/C)
  → setup.sh or manual skill copy · data/ seeded blank
        │
SETUP INTERVIEW (eos-vto, Setup mode — 4 questions, <10 min)
  → company name · leadership team → seats seeded in accountability.md
  → L10 slot · current quarter → rocks/YYYY-QN/ folder created
  → closing step offers optional install registration (REGISTRY.md) — once, never again
        │
VISION & STRUCTURE (working sessions, human-led, agent-drafted)
  → eos-vto fills data/vision.md (Eight Questions, incl. 1-Year Plan)
  → eos-accountability finalizes seats, one owner each, five roles per seat
  → eos-rocks drafts 3–7 Rocks traced to 1-Year Plan goals → TEAM COMMITS them
        │
WEEKLY CYCLE (the heartbeat — repeats every week of the quarter)
  → eos-scorecard logs the week's 5–15 measurables (one owner, one goal each)
      → status is computed from goal vs. actual; off-track drops into the
        week file's Issues Dropped list; blanks are MISSING (week cannot
        close); un-producible numbers are DARK with their dependency named
      → the Explainer writes Fact vs. Hypothesis for anything off track
      → the self-check runs the six data guards (from week 2 onward)
      → 3 consecutive off-track weeks → drafted Issue escalates automatically
  → eos-l10 Prep: pre-read = Scorecard + Rock "needed this week" lines
      + open Issues with DRAFT root causes attached
  → eos-l10 Run (90 min): Segue 5 · Scorecard 5 · Rock Review 5 · Headlines 5
      · To-Do Review 5 · IDS 60 · Conclude 5 — reporting segments, no discussion
  → eos-ids in the IDS segment: top-3 Issues → Identify (team confirms or
      corrects the drafted root cause) → Discuss → Solve = decision
      + To-Dos (one owner, most due in 7 days) + cascading messages
  → eos-todos tracks the 7-day To-Dos (90%+ weekly completion target)
  → eos-l10 Capture writes the meeting file; solved Issues move to issues/solved/
        │
QUARTER END
  → eos-rocks scores every Rock binary: complete / not_done / dropped
      (80% completion is the healthy target)
  → next quarter: new Rocks drafted from the 1-Year Plan, cycle repeats
```

---

## Integration points — how other tools plug in

This package is deliberately boring technology: plain markdown, YAML frontmatter, and three small conventions. Anything that can read a text file can integrate.

### 1. The skill frontmatter standard

Every `skills/*/SKILL.md` opens with the same YAML frontmatter — this is the contract a host tool (Claude Code, Claude Projects, or any Agent Skills reader) loads:

```yaml
---
name: eos-scorecard            # stable skill id, matches the folder name
description: Use when …        # trigger phrasing — when the agent should reach for this skill
license: MIT
metadata:
  package: ghost-hosts-eos-agent
  version: 1.2.0               # package version this skill shipped in
  updated: 2026-12-01
file-access: [data/scorecard/, templates/scorecard-week.md, …]  # declared read/write scope
---
```

`file-access` is the machine-readable version of the table above: a host or a reviewer can see, per skill, exactly which parts of `data/` it may touch.

### 2. Data contracts — one per file type

State lives in YAML frontmatter; narrative lives in the markdown body. Field names are stable across versions — treat them as an API.

| File | Frontmatter contract |
|------|----------------------|
| Rock (`data/rocks/YYYY-QN/*.md`) | `id`, `title`, `owner`, `quarter`, `status` (on_track / off_track / complete / not_done / dropped), `created`, `due`, `needs_this_week`, optional `milestones[]` (title / due / status). Body carries the measurable outcome and the **Traces To** 1-Year Plan goal. |
| Issue (`data/issues/open|solved/*.md`) | `id`, `title`, `priority` (1–5), `category` (people / process / data / vision / traction), `ids_stage` (identified / discussed / solved), `created`, `root_cause_status` (**draft** = agent-proposed, **confirmed** = humans agreed — nothing downstream may treat a draft as settled). |
| To-Do (`data/todos/*.md`) | `id`, `title`, `owner`, `due`, `status` (open / complete), `source` (l10 / ids / quarterly / adhoc), `created`, `completed_on`. |
| Scorecard week (`data/scorecard/weeks/YYYY-WNN.md`) | `week`, `date`. Body: the measurables table (Measurable · Owner · Goal · Actual · Status) plus the **Explainer** section — Fact / Hypothesis / So what per off-track or materially moved measurable. Status is **computed** by the agent from Goal vs. Actual (never typed): `on_track` / `off_track` / `missing` (no actual; the week cannot close) / `dark` (source cannot produce it yet; excluded from the rollup) / `report` (flow count). Two mechanical sections follow the table: **Issues Dropped This Week** (every off-track measurable, generated) and **Waiting On** (every dark measurable with its dependency and unblocking Rock). |
| L10 meeting (`data/meetings/l10/YYYY-MM-DD.md`) | `date`, `attendees`, `rating` (1–10, set by the team at Conclude). |
| Scorecard definitions (`data/scorecard/metrics.md`) | Table format, no frontmatter: each measurable has one owner (a seat from the Accountability Chart), one **type** (`count` / `percent` / `currency` / `yes/no` / `parts` — a pair stored as numerator + denominator), one weekly goal (a number, never a range; `report` for a flow count), a **written definition**, and a **source + feed state**: one named source system (categories in `CONNECTIONS.md`) and CONNECTED, MANUAL (owner + cadence), or DARK (dependency + unblocking Rock named in the row). |
| V/TO (`data/vision.md`) & Chart (`data/accountability.md`) | Document format, no frontmatter: headed sections per the Eight Questions / per seat, with a "Last updated" date line the owning skill maintains. The V/TO's 1-Year Plan measurables are **canonical facts**: other files reference them and never restate them with a different value; the Scorecard self-check flags disagreements. |

A connector that later fetches Scorecard numbers automatically (roadmap, not shipped) writes against the Scorecard week contract above and the definitions in `metrics.md` — the definitions were written to be applied mechanically.

### 3. The `.eos-agent` marker

The file `.eos-agent` at the package root marks a **data root**. Skills search upward from the working directory for this file to locate `data/`. Its contents are three lines:

```
package: ghost-hosts-eos-agent
version: 1.2.0
marker: …
```

Any tool that needs to find "the company's EOS folder" looks for this marker instead of guessing paths. When you copy the package elsewhere, the marker travels with it.

### 4. The `VERSION` file

One line, the current package version, semver. The install self-check and the registration form both ask the operator to read it — that's how support conversations and the user registry know which version an install is running. Per-skill `metadata.version` in frontmatter is kept in lockstep with `VERSION` at each release.

### 5. Registration (opt-in, human-powered)

`.github/ISSUE_TEMPLATE/register-install.yml` is a standard GitHub issue form. It is the package's only "tracking" surface, and it is a form a human fills in — **there is no telemetry, no phone-home code, and no script in this package that reports usage.** See `REGISTRY.md` for the deal.

---

## Upgrading without breaking a company

Upgrades replace `skills/` and `templates/` only. `data/` is never part of an upgrade — it belongs to the company running the package. Check `CHANGELOG.md` before upgrading; version bumps follow semver (patch = wording fixes, minor = new capability, major = data-contract change, which will always be called out at the top of the changelog entry).
