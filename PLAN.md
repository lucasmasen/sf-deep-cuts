# sf deep cuts: plan

## goal
a public repo of fun, specific, true findings about san francisco from its open data, each one a small investigation with sql you can read, an answer in one sentence, and a chart. a site in docs/ (github pages) lists them. every finding should be something a friend would send to a group chat.

## rules
- duckdb sql is the core language. python only for fetching and charting. a small c++ or rust tool is fine where it's genuinely faster (a big csv converter, a geo lookup), with a readme line on why.
- aggregate only. drop plate numbers, names, case notes and exact addresses before anything is saved. round locations to the block or neighborhood. never feature one person's home.
- never commit raw downloads over 5 MB: keep them in data/raw/ (gitignored) and commit small derived tables (csv or parquet under 2 MB) so results are reproducible.
- each finding states the dataset, date range and any caveat. no claim the data doesn't support.
- original writing and charts only.

## investigations (in order; split each into small commits: fetch, clean, query, answer, chart, site entry)
- [x] the most ticketed block in sf, the worst hour to park there, and how much it costs drivers a year (parking citations)
- [x] street cleaning: how much of all ticketing it is, when and where
- [x] the quietest day of the year
- [ ] street cleaning tickets per car (needs a good count of cars by neighborhood)
- [ ] 311 heat map: what each neighborhood complains about most, and the weirdest complaint categories
- [ ] muni: which line is late most often, and at what time of day
- [ ] the city's trees: most common species by neighborhood, the oldest planted trees, the rarest ones
- [ ] film sf: every movie scene filmed in the city, by neighborhood and decade
- [ ] towed: where and when cars get towed most
- [ ] building permits: the neighborhoods remodeling the fastest
- [x] site: docs/index.html listing every finding with its charts, mobile friendly

## waiting on lucas
nothing right now.

## log
- 2026-12-29 6pm PT: built from lucas's mac, where the data site is reachable. three findings run for real, charts drawn in sql, site live. the cloud builder is paused: its sandbox could not reach data.sf.gov from 12/15 to 12/29.
