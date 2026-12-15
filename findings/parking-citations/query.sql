-- NOT RUN YET (data.sfgov.org was unreachable from the sandbox).
-- Draft: most ticketed block, worst hour, yearly cost.
-- Expects data/raw/citations_by_block_hour.csv, aggregated server-side by
-- scripts/fetch.py (block-level street name rounded, no plates, no exact address):
--   columns: block, hour, tickets, total_fine
-- Dataset/column names must be confirmed against the live schema before running.
WITH by_block AS (
  SELECT block, sum(tickets) AS tickets, sum(total_fine) AS fines
  FROM read_csv_auto('data/raw/citations_by_block_hour.csv')
  GROUP BY block
), top_block AS (
  SELECT * FROM by_block ORDER BY tickets DESC LIMIT 1
)
SELECT c.block, c.hour, c.tickets
FROM read_csv_auto('data/raw/citations_by_block_hour.csv') c
JOIN top_block USING (block)
ORDER BY c.tickets DESC;
