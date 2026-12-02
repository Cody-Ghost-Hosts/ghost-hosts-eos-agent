# Starter Scorecard — Short-Term Rental Operator

*A starting draft for an STR management company, built from real operator practice. Copy this into `data/scorecard/metrics.md`, replace the seats with names from your Accountability Chart, and set goals your team agrees are real. Ten measurables — inside the 5–15 rule. Every one is weekly, every one has one owning seat, and most are leading activities your team controls, not lagging results you watch.*

## How to use this starter

1. In the L10 or a working session, walk the list with your leadership team. Cut anything your company doesn't run on; add at most a couple that it does.
2. Assign each measurable to the **seat** that owns the work — then put the seat owner's name in. If a measurable fits no seat, your Accountability Chart has a gap. Fix the chart, don't fudge the owner.
3. Set each weekly goal together. A goal the team expects to hit about 80% of weeks is calibrated right.
4. Keep the written definition. The first time two people count the same number differently, the definition is what settles it.
5. **Run the connection check before week 1.** For every measurable, name the source system it comes from and its feed state (see `CONNECTIONS.md`): CONNECTED (the data comes from that system today), MANUAL (a named seat owner enters it on a named cadence), or DARK (the source cannot produce the number yet — name the dependency and the Rock or event that unblocks it). A measurable that maps to nothing your company runs gets decided at setup, not discovered from a "No data" cell in week 1. The Source and Feed columns below are examples — replace them with your stack.

## The measurables

| # | Measurable | Owning Seat | Type | Weekly Goal (example) | Source (example) | Feed (example) | Definition |
|---|-----------|-------------|------|----------------------|------------------|----------------|------------|
| 1 | Guest messages answered within 1 hour % | Guest Communications | percent | ≥ 95% | Guest-messaging platform | CONNECTED | Of all guest messages received Mon–Sun across channels, the % whose first team response landed within 60 minutes. |
| 2 | 5-star review % | Guest Communications | percent | ≥ 85% | Guest-messaging platform | CONNECTED | Of reviews posted this week, the % rated 5 stars. (Small weeks swing — judge it on the 13-week trend, not one week. That is also why the goal is 85%, not 100%: at a handful of reviews a week, a 100% goal means one 4-star review fails the week. The agent will warn you if you set 100% anyway — the warning is recorded, the call stays yours.) |
| 3 | Maintenance tickets open > 7 days | Maintenance / Operations | count | ≤ 3 | Operations platform | CONNECTED | Count at end of Sunday: open work orders older than 7 days. A stock number — it exposes aging, not effort. |
| 4 | Maintenance tickets closed | Maintenance / Operations | count | ≥ [team sets] | Operations platform | CONNECTED | Work orders marked complete Mon–Sun. A count — record the count, not a ratio. Pair with #3: closing fast while the old pile grows is not health. |
| 5 | Cleans completed on time % | Housekeeping / Operations | percent | ≥ 98% | Operations platform | CONNECTED | Of cleans scheduled Mon–Sun, the % finished and marked ready before the guest check-in time. |
| 6 | Inspections completed % | Housekeeping / Operations | percent | ≥ 95% | Operations platform | CONNECTED | Of scheduled property inspections (per your inspection coverage rule), the % completed and logged. |
| 7 | Revenue vs. goal % | Revenue | percent | ≥ 100% | Pricing / revenue tool | CONNECTED | Booked room revenue for the trailing 7 days of arrivals vs. the weekly pace goal from the forecast. |
| 8 | New bookings taken | Revenue | count | ≥ [team sets] | Property management system | MANUAL — seat owner enters Mondays | Confirmed reservations created Mon–Sun, all channels. The leading edge of #7. |
| 9 | Onboarding pipeline — properties in progress | Onboarding | count | report | Pipeline spreadsheet | MANUAL — seat owner enters Mondays | Properties signed but not yet live, by stage. This one is a count to review, not a pass/fail — declare its goal as `report`. It is exempt from status, never from being recorded. |
| 10 | Owner statements sent on time | Finance | yes/no | Yes | Accounting system | MANUAL — seat owner confirms weekly | Prior-month statements sent by the agreed date. In non-statement weeks, report progress status against the close checklist. |

## How the numbers are guarded

- **Status is computed, never typed.** The agent calculates on track / off track from goal vs. actual when the week is logged. An off-track measurable drops into the week file's Issues section automatically, the week it misses — it does not wait to be noticed.
- **No silent blanks.** An unrecorded actual is MISSING, by name, and a week with a MISSING row cannot be closed. A number that cannot exist yet is DARK, with its dependency named — never "No data."
- **Goals are required from week 2.** Week 1 may run goal-less while the team calibrates; the self-check fails any measurable still missing a goal after that (measurables declared `report` excepted).
- **Facts live in one place.** A number that also appears on the V/TO (units under management, say) is stored there and referenced here — if two files ever state it differently, the self-check flags the conflict instead of letting both stand.

## Notes from the field

- **Guest communication is the canary.** Response time slips before reviews do, and reviews slip before owners call. If you only keep five measurables, keep #1, #3, #5, #7, and #9.
- **Onboarding belongs on the Scorecard** in any company actively signing properties. Onboarding pain is invisible in revenue until a quarter later; the pipeline count makes it a weekly conversation instead of a quarterly surprise.
- **Don't add a net income line here.** Monthly financials lag ~30 days and belong in the monthly close review. The Scorecard is a weekly pulse of things the team can still change this week. Cash on hand is the exception most operators keep — add it as #11 if cash is tight.
- **Every number gets explained.** With the `eos-scorecard` skill, each week's file carries an Explainer section: what moved, what's fact, what's hypothesis. The owner confirms or corrects the hypothesis in the L10. That's the difference between a scoreboard you glance at and a system that thinks with you.
