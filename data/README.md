# Your EOS Data

This folder is your company's EOS, as plain files. The skills in `../skills/` read and write here — and only here. Everything is markdown with YAML frontmatter where state matters, so any tool (and any future, better AI model) can read it, and a human can open any file and understand it without the agent.

## Layout

| Path | What lives there | Written by |
|------|------------------|------------|
| `vision.md` | Your V/TO — the Eight Questions on two pages | `eos-vto` |
| `accountability.md` | Your Accountability Chart — seats, owners, 5 roles each | `eos-accountability` |
| `scorecard/metrics.md` | Your Scorecard measurable definitions | `eos-scorecard` |
| `scorecard/weeks/YYYY-WNN.md` | One file per week, with the Explainer notes | `eos-scorecard` |
| `rocks/YYYY-QN/rock-NNN-slug.md` | One file per Rock | `eos-rocks` |
| `issues/open/` · `issues/solved/` | The Issues List — open and solved (never delete solved) | `eos-ids` |
| `todos/todo-NNN-slug.md` | One file per To-Do | `eos-todos` |
| `meetings/l10/YYYY-MM-DD.md` | One file per Level 10 Meeting | `eos-l10` |
| `people/` | Person files, if you keep them (evaluations are human judgments, recorded here) | humans, via `eos-accountability` audit references |

## Rules of the house

- **One writer per file family.** Each skill writes only its own files and reads everyone else's. That keeps a single source of truth per tool.
- **Show before write.** The agent shows you every change and writes only after you approve. If it ever doesn't, that's a bug — say so.
- **The files are the truth.** If the agent's memory and a file disagree, the file wins. If two files disagree, that's an Issue.
- **Facts live in one place.** The V/TO's 1-Year Plan measurables are canonical. Other files reference those numbers; they don't restate them. A restated number that disagrees with the canonical one is a conflict to reconcile, not a second truth.
- **Blanks have names.** A Scorecard actual that isn't recorded is MISSING (and blocks the week from closing); a number whose source can't produce it yet is DARK, with its dependency named. Neither ever hides as an empty cell or a "No data" cell.
- **Keep this folder private.** It holds your strategy, your numbers, and your people's commitments. If you sync it (git, a synced drive), use a private repository/folder.
- **Back it up** the way you'd back up any business record.
