# NOTICE — Attribution and Pattern Credits

This package stands on other people's open work. Here is what came from where.

## Copied and adapted (text reuse, MIT)

- **CEOS** by Brad Feld — https://github.com/bradfeld/ceos (MIT, Copyright (c) 2026 Brad Feld)
  The base machinery: skill structure and workflow text for V/TO, Accountability
  Chart, Scorecard, Rocks, L10, IDS, and To-Dos; the markdown + YAML frontmatter
  data model; the templates. Adapted by Get Ghost Hosts LLC: renamed `ceos-*` →
  `eos-*`, canonical-method corrections applied (see CHANGELOG.md), the
  Explainer / root-cause-first-pass layer added, STR starter content added,
  packaging and install rewritten for non-developer operators.

## Patterns adopted (structure and craft only, no text copied)

- **traction-eos** by Wondel.ai — https://github.com/wondelai/skills (MIT)
  Patterns: the Six-Component Quick Diagnostic (score the business, name the
  failing components, name the next action for each); a "when to use this /
  when to reach for something else" fit section; example prompts written the
  way a user actually talks.
- **company-os** by Alireza Rezvani — https://github.com/alirezarezvani/claude-skills (MIT)
  Patterns: skill frontmatter standard (`license` + `metadata` block with
  version/author/updated); a keywords list for discoverability; documenting
  multiple install paths (plugin, CLI, manual copy, ZIP upload).
- **eos-implementer** (bespoke skill for H&J Fence Supply, jmigrala/priceyourfence, via skills.lc)
  Patterns: the session-opening protocol (load company context, state current
  EOS status in one sentence, name a missing L10 cadence as the most urgent
  gap); named workflows (`/run-l10` style triggers); per-workflow output
  specs; industry-specific measurable examples as a starter pattern; the
  "always load the live document, never the reference copy" rule.
- **hq-eos** by mikeburt-HQ — https://github.com/mikeburt-hQ/hq-eos
  A CEOS fork; reviewed. Its L10 variant lets the meeting write issue files
  directly — noted, not adopted (this package keeps single-writer-per-file
  discipline from CEOS).
- **eos-level10** in tarsly/mbg-library
  Pattern: named meeting modes (prep / run / capture) — adopted as the mode
  names in `eos-l10`.

## Method source

EOS method corrections follow canonical EOS Worldwide sources (eosworldwide.com:
Scorecard, Data Component, Issues List, V/TO, Level 10 Meeting, EOS Process)
as compiled in the Ghost Hosts EOS implementation research, December 2026.
Where any upstream skill text conflicted with the canonical method, the
canonical method won and the text was corrected.

## Operator evidence

Starter content reflects real operator practice from working EOS libraries:
per-seat "what do I bring" L10 prep, an Onboarding seat reporting pipeline
status weekly, and STR measurables (guest communication response time,
cleaning/inspection completion, onboarding pipeline). No client data is
included anywhere in this package.
