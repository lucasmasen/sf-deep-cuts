# Street cleaning is 39% of all tickets

**500,930 of the year's 1,272,816 tickets were for street cleaning, worth $52.6 million.** 57% were written between 6 and 10am, and 17% between midnight and 6am.

![Street cleaning tickets by hour](../../docs/charts/cleaning-hours.svg)

![Street cleaning tickets by neighborhood](../../docs/charts/cleaning-neighborhoods.svg)

[query.sql](query.sql) makes [by_hour.csv](by_hour.csv), [by_neighborhood.csv](by_neighborhood.csv) and the charts.

## Caveats

- Data: [SFMTA Parking Citations & Fines](https://data.sf.gov/d/ab4h-6ztd), December 1, 2025 to November 30, 2026, downloaded December 29, 2026.
- Neighborhoods are plain counts. The first plan was tickets per car, but that needs a count of cars by neighborhood, and I haven't found a good one yet. Big neighborhoods rank high partly because they are big.
- About 1.6% of all tickets have no neighborhood and are left out of the neighborhood chart.
