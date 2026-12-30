# sf deep cuts

San Francisco wrote 1,272,816 parking tickets in a year. This asks that data odd questions in SQL. **[See the answers](https://lucasmasen.github.io/sf-deep-cuts/)**

| Question | Answer |
|---|---|
| [Which block gets the most tickets?](findings/parking-citations) | The first block of Drumm Street, 8,502 of them |
| [What's the most common ticket?](findings/street-cleaning) | Street cleaning, 39% of them all |
| [Which day is quietest?](findings/quietest-day) | Thanksgiving, 164 in the whole city |

![Tickets on the ten most ticketed blocks](docs/charts/top-blocks.svg)

## How it works

1. `scripts/fetch_citations.py` downloads a year of tickets from [DataSF](https://data.sf.gov/d/ab4h-6ztd), about 110 MB. It never asks for license plates.
2. [`sql/clean.sql`](sql/clean.sql) fixes street names ("07TH ST" and "7TH STREET" are the same place) and turns each address into a block.
3. Each folder in `findings/` has one query that answers its question.
4. [`sql/chart.sql`](sql/chart.sql) draws the charts. They are SVG pictures written by SQL, with no charting library.

## Run it

You need Python 3 and [DuckDB](https://duckdb.org/).

```bash
python3 scripts/fetch_citations.py 2025-12-01 2026-12-01
for q in findings/*/query.sql; do duckdb < "$q"; done
```

Only counts are published: by block, neighborhood, hour or day.

Built with Claude Code.
