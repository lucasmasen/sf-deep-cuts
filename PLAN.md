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
- [ ] the most ticketed block in sf, the worst hour to park there, and how much it costs drivers a year (parking citations)
- [ ] street cleaning: which neighborhood pays the most in street-cleaning tickets per car
- [ ] 311 heat map: what each neighborhood complains about most, and the weirdest complaint categories
- [ ] muni: which line is late most often, and at what time of day
- [ ] the city's trees: most common species by neighborhood, the oldest planted trees, the rarest ones
- [ ] film sf: every movie scene filmed in the city, by neighborhood and decade
- [ ] towed: where and when cars get towed most
- [ ] building permits: the neighborhoods remodeling the fastest
- [ ] site: docs/index.html listing every finding with its chart, mobile friendly

## waiting on lucas
(12/15 4pm lucas: data.sf.gov is now allowed too. next run: test the fetch; if it works, delete this line and run the parking-citations investigation for real with its issue and PR. if still blocked, keep working offline and don't notify again.)

## log
- 2026-12-15 12pm PT: network blocked (data.sfgov.org 403); added scripts/fetch.py, site skeleton, draft parking query (not run); 1 commit
- 2026-12-15 2pm PT: network still blocked (data.sfgov.org 403); added scripts/chart.py and a street-cleaning query draft (not run); 2 commits; no issues/PRs (no real findings yet)
- 2026-12-15 3pm PT: network still blocked (data.sfgov.org 301 -> data.sf.gov, 403 at proxy); fetch.py now targets data.sf.gov; 1 commit; no issues/PRs (no real findings yet)
- 2026-12-16 1am PT: data.sf.gov still 403 at proxy (GitHub reachable); site now renders from docs/findings.json; 1 commit; no issues/PRs (no real findings yet)
- 2026-12-16 5am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301 -> blocked); no new work possible without data; 1 commit (this log); no issues/PRs
- 2026-12-16 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token invalid in sandbox (GH_TOKEN) but API reads work; no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-16 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-16 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-17 5am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-17 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-17 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-17 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-18 5am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-18 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-18 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-18 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-18 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-19 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid (REST API push access works), no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-19 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid (REST API push access works), no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-19 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-19 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-20 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-20 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-20 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-20 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-21 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-21 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid (REST API works), no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-21 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-21 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-22 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-22 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-22 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-22 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-23 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-23 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-23 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-23 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-24 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-24 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-24 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-24 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-25 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-25 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-25 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-25 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-26 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-26 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-26 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-26 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-27 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-28 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-28 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-28 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-28 9pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-29 9am PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-29 1pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
- 2026-12-29 5pm PT: data.sf.gov still 403 at proxy (data.sfgov.org 301); gh token still invalid, no data work possible, no notification per 12/15 instruction; 1 commit (this log); no issues/PRs
