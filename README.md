# sf deep cuts

Weird, specific questions about San Francisco, answered with SQL on the city's own open data.

Each investigation is one folder: the question, the SQL (DuckDB), the answer, and a chart. The site in `docs/` shows them all.

## How it works

- Data comes from [DataSF](https://datasf.org/opendata/) (public, open license). Raw downloads are not committed; `scripts/fetch.py` pulls them.
- Queries run in [DuckDB](https://duckdb.org/), straight over CSV or Parquet.
- Findings are aggregated. No individual's plate, name or exact address is ever published.

Built with Claude Code.
