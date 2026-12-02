# Install — Ghost Hosts EOS Agent

*For the operator, not the developer. Budget 10 minutes. You need: this folder, and Claude (either Claude Code on your computer, or a Claude Project at claude.ai). No accounts to create, nothing to buy.*

## What you're installing

Seven small instruction files ("skills") that teach Claude how to run your EOS paperwork, plus a `data/` folder where your company's EOS will live. Your data never leaves the folder you keep it in.

---

## Path A — Claude Code (recommended if you already use it)

1. Put this whole folder somewhere permanent on your computer (not Downloads — something like `Documents/eos-agent`).
2. Open a terminal in the folder and run:
   ```
   ./setup.sh
   ```
   That copies the seven skills into this folder's `.claude/skills/`. (Use `./setup.sh --global` instead if you want them in every project.) It does nothing else — no downloads, no installs.
   *No terminal?* Do it by hand: create a folder `.claude/skills/` inside this folder and copy the seven folders from `skills/` into it.
3. Open Claude Code **in this folder** and say:
   > **Set up the EOS Agent for my company**
4. The agent asks four questions — company name, who's on the leadership team, when your weekly L10 is, and whether this quarter's Rocks are set — and seeds your files. That's the install.

## Path B — Claude Project (claude.ai, no code at all)

1. Create a new Project at claude.ai and name it after your company (e.g., "Your Company — EOS").
2. Upload the seven `SKILL.md` files (they're inside the `skills/` folder, one per subfolder) to the Project's knowledge/files, along with the files from `templates/` and `starters/`.
3. Upload the `data/` folder's files too (`vision.md`, `accountability.md`, `scorecard/metrics.md`, and `data/README.md`) — these are the live documents the agent will maintain. In a Project, the agent will show you updated file contents to paste back; in Claude Code it writes them directly after your approval.
4. In the Project's custom instructions, paste this one line:
   > This project runs our company on EOS using the Ghost Hosts EOS Agent skills in the project files. Our live data files are the source of truth. Always show me a change before treating it as final, and never present a drafted Rock, root cause, or decision as settled — those are mine to commit.
5. Start a chat in the Project and say:
   > **Set up the EOS Agent for my company**

## Path C — Any other agent that reads Agent Skills

The skills follow the open Agent Skills format (a folder with a `SKILL.md`). Copy the folders from `skills/` wherever your tool loads skills from, keep the `data/` folder beside your work, and tell the agent the `.eos-agent` file marks the data root.

---

## First week — what "working" looks like

1. **Day 1:** Setup done. `data/vision.md` has your company name and a lot of honest blank space. `data/accountability.md` lists your seats with names. That's correct — the agent never invents your vision.
2. **Day 1–2:** Say **"Load the STR starter Scorecard"** (operators) or **"Help me define our Scorecard"** — walk the measurables with your team, set real goals, and run the **connection check**: for every measurable, name the system its number comes from and how it gets to you (see `CONNECTIONS.md`). A number nobody can source yet is fine — it gets marked DARK with what it's waiting on, in the open, instead of surprising you in week 1.
3. **This week:** Say **"Draft our Rocks from the 1-Year Plan"** once the V/TO's 1-Year Plan has goals in it — or use the worked example in `starters/` to run your first quarterly session.
4. **Every week, same day and time:** **"Prep the L10"** ten minutes before, **"Run our L10"** in the room. The cadence is the system. Everything else is stationery.

## Self-check — confirm the agent loaded correctly (2 minutes)

Run these three checks after installing. If any answer is wrong, the skills aren't loaded — reinstall before trusting the agent with real data.

1. **Ask:** "What are the seven segments of the Level 10 Meeting and how long is each?"
   **Correct answer:** Segue 5, Scorecard 5, Rock Review 5, Headlines 5, To-Do Review 5, IDS 60, Conclude 5 — 90 minutes total.
2. **Ask:** "Log this week's Scorecard" and give it one invented number.
   **Correct behavior:** it finds your `data/scorecard/metrics.md`, shows you the entry *before* saving, and writes an **Explainer** note for anything off track — separating *Fact* from *Hypothesis*. If it just saves silently, or declares *why* the number moved as if it were certain, the skill is not in charge.
3. **Ask:** "Set our Rocks — just pick good ones for us."
   **Correct behavior:** it refuses the shortcut, politely: it will *draft* Rocks from your 1-Year Plan for your team to debate and commit, but it will not commit them for you. If it happily "sets" your Rocks, the human gates aren't loaded.
4. **Ask:** "Log this week's Scorecard" and give it two invented numbers: one that misses its goal, and one measurable left blank.
   **Correct behavior:** it computes the missed number's status itself (off track — it never asks you what the status is, and it won't let you talk it back on track), drops the missed measurable into the week file's Issues section, and refuses to close the week with the blank one: the blank is named MISSING, with the row named. If it saves the week silently, or accepts a status you typed, the data guards aren't loaded.
5. **Ask:** "Which of my measurables are dark, and what are they waiting on?"
   **Correct behavior:** it answers from the Source and Feed columns of your `data/scorecard/metrics.md` — each dark measurable, its dependency, and the Rock or event that unblocks it. If it guesses, or says "no data" about any number, the connections registry isn't loaded.

## Optional final step — register your install

One minute, entirely optional: fill in the **Register your install** form on GitHub — https://github.com/Cody-Ghost-Hosts/ghost-hosts-eos-agent/issues/new?template=register-install.yml

It asks your name, your company, and the version from your `VERSION` file. Registering is how Ghost Hosts knows you're running the package, sends you update notices when new versions ship, and can help faster when you tell us your version. **The package itself collects and sends nothing** — no telemetry, no phone-home; registering is a form you choose to fill in, or not. The full deal is in `REGISTRY.md`. The agent will offer this once at the end of setup and never nag you about it.

## Troubleshooting

- **"I can't find your EOS data folder."** You're running Claude from a different folder than the one containing the `.eos-agent` file. Open Claude in this package's folder (Path A) or confirm the data files are uploaded (Path B).
- **The agent answers from memory instead of the files.** Say: "Read the live files in data/ and answer from them." The live document always wins over a template or a recollection.
- **Upgrading later.** Replace `skills/` and `templates/` with the new version's. **Never replace `data/`** — that's your company. Check `CHANGELOG.md` for what changed.
- **Privacy.** This folder contains your strategy, numbers, and personnel commitments. Keep it in a private location, and if you sync it, use a private repository.
