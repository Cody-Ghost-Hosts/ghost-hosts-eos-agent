---
week: "{{week}}"
date: "{{date}}"
---

# Scorecard — {{week}}

*Logged: {{date}}*

*Status is computed by the agent from Goal vs. Actual — never typed by hand. Values: `on_track`, `off_track`, `missing` (no actual recorded — the week cannot close), `dark` (source cannot produce the number yet — see Waiting On; excluded from the rollup), `report` (flow count, reviewed not pass/failed).*

| Measurable | Owner | Goal | Actual | Status |
|------------|-------|------|--------|--------|
| [Measurable 1] | [Name] | [goal] | [actual] | on_track |
| [Measurable 2] | [Name] | [goal] | [actual] | off_track |
| [Measurable 3] | [Name] | [goal] | DARK | dark |

## Waiting On (dark measurables)

*One line per dark measurable: what it is waiting on and what unblocks it, copied from its row in `data/scorecard/metrics.md`. Dark measurables are excluded from the on/off-track count for the week.*

- [Measurable] — DARK: waiting on [dependency]; unblocks: [Rock or event]

## Issues Dropped This Week

*Generated mechanically: every off-track measurable lands here the week it misses, so the L10 works it instead of the number sitting in the table. The 3-consecutive-weeks escalation to a drafted Issue file still applies on top of this list.*

- [Measurable] — [actual] vs [goal] goal (off track)

## Explainer

*Required for every off-track measurable and anything that moved materially. Facts are what the data shows. Hypotheses are the agent's best explanation, labeled as such, for the owner to confirm or correct in the L10. A hypothesis is never stated as the cause.*

### [Measurable] — [actual] vs [goal] goal ([status], [streak note])

- **Fact:** [What the data shows]
- **Hypothesis:** [Best explanation, labeled as a guess]
- **So what:** [What it predicts, or "no action suggested"]

## Notes

*Escalations drafted, anything else the owner wants on record.*

- [Note]
