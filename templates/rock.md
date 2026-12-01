---
id: rock-001
title: "[Rock Title]"
owner: "[name]"
quarter: "{{quarter}}"
status: on_track
created: "{{date}}"
due: "{{quarter_end}}"
needs_this_week: "[The one thing that moves this Rock forward this week]"
# Optional: structured milestones with due dates (remove '#' to use)
# milestones:
#   - title: "First milestone"
#     due: "YYYY-MM-DD"
#     status: todo
#   - title: "Second milestone"
#     due: "YYYY-MM-DD"
#     status: todo
---

# [Rock Title]

## Measurable Outcome

*What does "done" look like at quarter end? Specific enough that anyone could call it done or not done.*

> [Example: "New-property onboarding runs from a documented checklist; the last 3 onboardings completed without the owner touching them"]

## Traces To

*Which 1-Year Plan goal does this Rock serve? A Rock that traces to nothing doesn't belong in the quarter.*

> [1-Year Plan goal #N]

## Milestones

- [ ] [First milestone — what happens first]
- [ ] [Second milestone — builds on the first]
- [ ] [Third milestone — gets to the finish line]

## Needed This Week

*Updated every week. A Rock with nothing needed this week is done, dropped, or not a Rock.*

> [Current next step — mirrors `needs_this_week` in the frontmatter]

## Notes

*Progress, blockers, and context during the quarter. Every status change gets a dated entry.*

- {{date}}: Rock created for {{quarter}}
