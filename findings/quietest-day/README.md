# The day you can almost get away with it

**Thanksgiving: 164 tickets in the whole city, against 4,680 on a usual Thursday.** Christmas had 212 and New Year's Day 302. The worst weekday is Tuesday (4,788 on a usual one), and Sunday is the lightest (933).

![The six days with the fewest tickets](../../docs/charts/quietest-days.svg)

[query.sql](query.sql) makes [by_day.csv](by_day.csv) and the chart. Each day is compared with the median for its own weekday.

## Caveats

- Data: [SFMTA Parking Citations & Fines](https://data.sf.gov/d/ab4h-6ztd), December 1, 2025 to November 30, 2026, downloaded December 29, 2026.
- October 18 and 19, 2026 are strangely low (191 and 532) and were not holidays. The city's site shows the same counts, so it isn't a download problem. I don't know the reason, and tickets may be missing.
