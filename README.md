# Ghost Hosts EOS Agent

**Run your company on EOS with an AI agent doing the paperwork — and the first pass at the thinking.**

A set of plain-language skills that teach Claude (or any agent that reads the open Agent Skills format) to run the Entrepreneurial Operating System machinery for a small company: the V/TO, the Accountability Chart, the weekly Scorecard, quarterly Rocks, the Level 10 Meeting, IDS, and To-Dos. Everything lives as markdown files in one folder — no database, no subscription, no vendor lock-in.

Built by **Get Ghost Hosts LLC**, adapted from Brad Feld's open-source [CEOS](https://github.com/bradfeld/ceos) (MIT), corrected against canonical EOS Worldwide method, and extended with the layer that makes an agent genuinely useful instead of just tidy:

- **The Explainer.** When the agent logs your Scorecard, it also writes — in plain English — what moved, what the data proves (*Fact*), and what it believes caused the move (*Hypothesis*, labeled as a hypothesis). You stop reading numbers and start reading meaning.
- **Root-cause first pass.** Off-track numbers and new Issues arrive at your L10 with a drafted 5 Whys already attached, built from your own data. Your team confirms or corrects it in the room. The agent drafts; it never declares.
- **Rocks that say what they need.** Every Rock is tracked weekly with one line — *what's needed this week to move this forward* — so a stalled Rock announces itself before the quarter does.
- **Data guards.** Status is computed from goal vs. actual, never typed by hand — and an off-track number drops into the week's Issues list automatically, the week it misses. A blank is never silent: an unrecorded number is named MISSING and blocks the week from closing, and a number whose source can't produce it yet is named DARK, with its dependency stated. Measurables are typed (a ratio can't hide in a count field), goals are required from week 2, a 100% goal on a small weekly count earns a plain warning at setup, and a fact lives in exactly one place — the V/TO — with restatements that disagree flagged as conflicts. A six-point self-check enforces all of it, mechanically, naming the row.
- **A connections registry.** Every measurable names the system its number comes from and how it gets here — CONNECTED, MANUAL on a named cadence, or DARK waiting on a named dependency (`CONNECTIONS.md`). Setup walks the operator's actual stack and maps every measurable before week 1, so a number that can't exist yet is a known state with an unblocking Rock attached, not a "No data" surprise.
- **Human gates, in writing, in every skill.** The agent never commits a Rock, never makes the Solve decision in IDS, never judges a person's fit for a seat, and never writes to any outside system. It prepares, pulls, flags, drafts, and formats. People decide. That is not a limitation of this package; it is what EOS is.

> This is an independent open-source project. It is **not affiliated with or endorsed by EOS Worldwide**. EOS®, Entrepreneurial Operating System®, Level 10 Meeting™, and Vision/Traction Organizer® are trademarks of EOS Worldwide. If you want a certified Implementer, hire one — this package makes a good one (or a good self-implementation) faster, it doesn't replace the humans.

## Who this is for

Owner-led companies of roughly 10–250 people whose leadership meeting is ninety minutes of status updates, whose quarterly priorities live on a slide nobody can score, and who find out how the month went when the books close three weeks late. There is a starter pack for **short-term rental operators** in `starters/` — a Scorecard and a worked example quarter of Rocks drawn from real operator practice, including the onboarding Rock most growing STR companies need first.

**Reach for something else when:** you don't yet know what you're executing toward (that's a strategy problem, upstream of any operating system), or you're three people still hunting for product-market fit (an operating cadence this formal will slow you down).

## The seven skills

| Skill | Say something like | What it does |
|-------|--------------------|--------------|
| `eos-vto` | "Set up the EOS Agent" · "Show me our V/TO" · "Score our EOS" | First-run setup, the V/TO (Eight Questions), Rock alignment checks, the six-component health check |
| `eos-accountability` | "Who owns what?" · "Audit the chart" | Accountability Chart — seats, one owner each, five roles per seat |
| `eos-scorecard` | "Log this week's numbers" · "Why did that number move?" | 5–15 weekly measurables, one owner + one goal each, binary on/off track, 13-week trends, the Explainer, automatic escalation at 3 off-track weeks |
| `eos-rocks` | "Draft our Rocks" · "How are Rocks tracking?" | 3–7 quarterly Rocks derived from the 1-Year Plan, weekly "needed this week" tracking, binary end-of-quarter scoring against the 80% target |
| `eos-l10` | "Prep the L10" · "Run our L10" | The 90-minute Level 10: Segue 5 · Scorecard 5 · Rock Review 5 · Headlines 5 · To-Do Review 5 · IDS 60 · Conclude 5 — with a pre-read that includes drafted root causes |
| `eos-ids` | "Add that to the Issues List" · "IDS this" | Issues List discipline, top-3 prioritization, Identify/Discuss/Solve with a drafted root-cause first pass, Solve = decision + owned To-Dos + cascading messages |
| `eos-todos` | "What's open?" · "Mark that done" | 7-day To-Dos: one owner, one due date, 90%+ weekly completion target |

## How it works

Everything is a file. A Rock is a markdown file with YAML frontmatter (`status`, `owner`, `due`). A week of Scorecard is a markdown table plus the Explainer notes. An Issue carries its 5 Whys draft and, later, its confirmed root cause. Human-readable, diffable, backable-up, and readable by any future model — which is the point of the next section.

### Designed to get better as models get better

This package contains **no code that thinks**. The skills are plain markdown instructions; the data is plain markdown. All reasoning — explaining a variance, drafting a root cause, proposing a Rock's next step — is *delegated to the model* with an instruction ("explain," "draft the 5 Whys from this evidence"), never scripted, canned, or tied to any model's name, version, context size, or prompt tricks. When a stronger model reads these same files next year, the explanations get sharper, the root-cause drafts get deeper, and the prep gets better — with zero changes to the package. The files are the stable part; the intelligence is rented and improving.

## Install

See **INSTALL.md** — written for a non-developer, testable in under 10 minutes, with a self-check at the end. Short version: for Claude Code, run `./setup.sh` (or copy `skills/` into your `.claude/skills/`); for Claude Projects/claude.ai, upload the skill files to a Project and keep the `data/` folder in the Project's files. Then open Claude in this folder and say **"Set up the EOS Agent for my company."**

**Maintainers and integrators:** see **REPO-MAP.md** for the full map of the package — every directory and key file, how the skills read and write the data layer, the install → setup → weekly cycle → quarter flow, and the integration points (frontmatter standard, data contracts, the `.eos-agent` marker, `VERSION`).

## Who's using it — register your install

Registration is **optional**, one minute, and human-powered: fill in the [Register your install](https://github.com/Cody-Ghost-Hosts/ghost-hosts-eos-agent/issues/new?template=register-install.yml) form and we know you're running the package, can send you update notices, and can help faster when you tell us your version. The package itself collects and sends **nothing** — no telemetry, no phone-home, ever. The full deal is in **REGISTRY.md**.

## Data and privacy

Your `data/` folder holds your strategy, your numbers, and your people's commitments. Keep it private, back it up, and if you sync it, use a private repository. The agent shows you every change before writing and writes only inside `data/`.

## Roadmap (not shipped — deliberately)

Nothing in this package is a placeholder. These are **not built yet** and are listed here instead of shipped as empty skills: Quarterly and Annual planning-session facilitation; a People Analyzer skill (evaluations are human judgments — the agent's role there needs more care than a v1 should claim); a read-only HTML dashboard; connectors that fetch Scorecard numbers from source systems automatically (the connections registry in `CONNECTIONS.md` now names every measurable's source and feed state, and you or your existing tools supply the numbers; the definitions are written so a connector can apply them later).

## Version

Current version: **1.2.0** — see `VERSION` and `CHANGELOG.md`. This package is versioned so improvements are visible over time; check the changelog before upgrading, and keep your `data/` folder when you do (upgrades replace `skills/` and `templates/`, never your data).

## License and credits

MIT License — see `LICENSE`. Base machinery adapted from CEOS by Brad Feld (MIT, Copyright (c) 2026 Brad Feld); his copyright notice is preserved in `LICENSE` as required. Patterns borrowed from other open EOS projects, and the method sources, are credited in `NOTICE.md`.
