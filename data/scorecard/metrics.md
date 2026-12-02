# Scorecard Measurables

## [Your Company] — STR Starter Set

*Seeded from `starters/str-scorecard.md`. Replace the seats with names from your Accountability Chart, set goals your team agrees are real, and replace the example Source and Feed entries with your own stack (run the connection check in `CONNECTIONS.md`) — then delete this note. The `eos-scorecard` skill owns this file from here.*

---

## How to Use

Each measurable has **one owner** (a seat on the Accountability Chart), **one weekly goal** (a number, not a range), a **type** (`count`, `percent`, `currency`, `yes/no`, or `parts` — a pair stored as numerator and denominator, displayed computed), a **named source with a feed state** (CONNECTED, MANUAL with a cadence, or DARK with its dependency and unblocking Rock named — see `CONNECTIONS.md`), and a **written definition**.

Status is **computed** from goal vs. actual when the week is logged — never typed by hand. It is binary: on track or off track. There is no yellow. Off track drops to the week file's Issues section the week it misses; 3 consecutive off-track weeks automatically becomes an Issue. An unrecorded actual is **MISSING** and blocks the week from closing; a number whose source cannot produce it yet is **DARK** — shown as DARK with its dependency, never "No data," and excluded from the rollup. Goals are required from week 2 (a flow count the team only reviews declares its goal as `report`).

---

## Measurables

| Measurable | Owner (seat) | Type | Weekly Goal | Source | Feed | Definition |
|------------|--------------|------|-------------|--------|------|------------|
| Guest messages answered within 1 hour % | [Name] (Guest Communications) | percent | ≥ 95% | [Guest-messaging platform] | [CONNECTED] | Of all guest messages received Mon–Sun, % whose first team response landed within 60 minutes |
| 5-star review % | [Name] (Guest Communications) | percent | ≥ 85% | [Guest-messaging platform] | [CONNECTED] | Of reviews posted this week, % rated 5 stars — judge on the 13-week trend |
| Maintenance tickets open > 7 days | [Name] (Maintenance/Operations) | count | ≤ 3 | [Operations platform] | [CONNECTED] | Count at end of Sunday: open work orders older than 7 days |
| Maintenance tickets closed | [Name] (Maintenance/Operations) | count | [set with team] | [Operations platform] | [CONNECTED] | Work orders marked complete Mon–Sun — a count, not a ratio |
| Cleans completed on time % | [Name] (Housekeeping/Operations) | percent | ≥ 98% | [Operations platform] | [CONNECTED] | Of cleans scheduled Mon–Sun, % finished and ready before check-in time |
| Inspections completed % | [Name] (Housekeeping/Operations) | percent | ≥ 95% | [Operations platform] | [CONNECTED] | Of scheduled inspections per the coverage rule, % completed and logged |
| Revenue vs. goal % | [Name] (Revenue) | percent | ≥ 100% | [Pricing / revenue tool] | [CONNECTED] | Booked room revenue, trailing 7 days of arrivals, vs. weekly pace goal |
| New bookings taken | [Name] (Revenue) | count | [set with team] | [Property management system] | [MANUAL — seat owner enters Mondays] | Confirmed reservations created Mon–Sun, all channels |
| Onboarding pipeline — properties in progress | [Name] (Onboarding) | count | report | [Pipeline spreadsheet] | [MANUAL — seat owner enters Mondays] | Properties signed but not yet live, by stage — a flow count, reviewed not pass/failed |
| Owner statements on schedule | [Name] (Finance) | yes/no | Yes | [Accounting system] | [MANUAL — seat owner confirms weekly] | Prior-month statements sent by the agreed date; in other weeks, close-checklist progress |
