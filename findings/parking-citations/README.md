# The most ticketed block in SF

**The first block of Drumm Street: 8,502 tickets in a year, $1.74 million in fines.** Second place got 4,024. The middle block, among the 15,810 with at least one ticket, got 21.

![Tickets on the ten most ticketed blocks](../../docs/charts/top-blocks.svg)

- 72% of its tickets were written between 8 and 11am.
- Most are for parking in a stand ("PK STANDS", 4,368) or a bus zone (2,462). A bus zone ticket is usually $443, and this block has 30% of the city's.

[query.sql](query.sql) makes [top_blocks.csv](top_blocks.csv), [winner_by_hour.csv](winner_by_hour.csv) and the charts.

## Caveats

- Data: [SFMTA Parking Citations & Fines](https://data.sf.gov/d/ab4h-6ztd), December 1, 2025 to November 30, 2026, downloaded December 29, 2026.
- A "block" is a street name plus a hundred range (0-99, 100-199). 96.7% of tickets have an address that fits. The rest (garages, corners, blanks) are left out of the ranking.
- Fines are the amount on the ticket, not what was paid. Late fees and dismissed tickets are not in the data.
- Tickets show where officers write them, which is not the same as where people park worst.
