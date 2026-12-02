# Scorecard Measurables

## {{company_name}}

*The 5–15 weekly numbers that give an absolute pulse on the business. Reviewed every week in the L10.*

---

## How to Use

Each measurable has **one owner** (from a seat on the Accountability Chart), **one weekly goal** (a number, not a range), a **type**, a **named source system with a feed state**, and a **written definition** so two people counting it get the same answer.

**Status is computed, never typed.** The agent calculates on track / off track from the goal and the actual. Nobody — owner or agent — records a status by opinion. There is no yellow. Off track drops to the Issues List in the week file's Issues section; 3 consecutive off-track weeks automatically becomes an Issue.

**Types.** Every measurable declares one: `count`, `percent`, `currency`, `yes/no`, or `parts` (a pair stored as numerator and denominator, displayed computed — "78 of 82 = 95%"). A count field takes a count; a ratio typed into it is rejected with the reason stated.

**No silent blanks.** An actual that isn't recorded is a named state — **MISSING** — and a week with a MISSING row cannot be closed. A measurable whose source cannot produce the number yet is **DARK**: the row names its source, its dependency, and the Rock or event that unblocks it, and the week file shows it as DARK (never "No data") and excludes it from the on/off-track rollup.

**Feeds.** Each measurable names where its number comes from and how it gets here: **CONNECTED** (the data comes from that system today — export, sheet, or read), **MANUAL** (a named seat owner enters it on a named cadence), or **DARK** (cannot be produced yet; dependency named). See `CONNECTIONS.md` for the categories. Nothing is ever presented as auto-fed until it is.

**Goals are required.** A measurable may run goal-less in its first week only. From week 2, the self-check fails any measurable still missing a goal. A measurable the team only reviews (a flow count) declares its goal as `report` — exempt from status, never exempt from being recorded.

**Goal sanity.** A percent goal set at 100% on a small weekly count means one miss makes the whole week off track. The agent warns about this at setup, shows the starter default, records that the warning was shown — and the team's number stands.

Good measurables are:
- **Owned** by one person
- **Countable** — a specific number, produced weekly
- **Leading** where possible — activities the team controls that predict results
- **Defined** — one sentence saying exactly how the number is counted
- **Sourced** — one named system, one feed state, no orphans

Keep the total between 5 and 15. This is a pulse, not a dashboard.

---

## Measurables

| Measurable | Owner (seat) | Type | Weekly Goal | Source | Feed | Definition |
|------------|--------------|------|-------------|--------|------|------------|
| Weekly Revenue | [Name] (Finance) | currency | $[amount] | [Accounting system] | [CONNECTED / MANUAL — cadence / DARK — dependency] | [How counted, e.g., "Bookings received Mon–Sun, gross"] |
| New Customers | [Name] (Sales/Marketing) | count | [number] | [Booking system] | [state] | [How counted] |
| Cash on Hand | [Name] (Finance) | currency | $[amount] | [Accounting system] | [state] | [How counted] |
| [Your Measurable] | [Name] ([Seat]) | [type] | [goal] | [source system] | [state] | [How counted] |
