-- Which block gets the most parking tickets, for what, and at what hour?
-- Run from the repo root: duckdb < findings/parking-citations/query.sql
.read sql/clean.sql
.read sql/chart.sql

CREATE TEMP TABLE blocks AS
SELECT street, block, count(*) AS tickets, round(sum(fine)) AS fines, mode(violation_desc) AS top_violation
FROM tickets
WHERE street IS NOT NULL
GROUP BY ALL;

CREATE TEMP TABLE top_blocks AS
SELECT row_number() OVER (ORDER BY tickets DESC, street) AS ord, block_name(street, block) AS label,
       tickets AS value, fines, top_violation
FROM blocks QUALIFY ord <= 10;

-- every ticket on the winning block
CREATE TEMP TABLE winner AS
SELECT t.* FROM tickets t
JOIN (SELECT street, block FROM blocks ORDER BY tickets DESC LIMIT 1) w USING (street, block);

CREATE TEMP TABLE winner_hours AS
SELECT hour(issued) AS ord, count(*) AS value FROM winner GROUP BY ALL;

COPY (SELECT ord AS rank, label AS block, value AS tickets, fines, top_violation FROM top_blocks ORDER BY ord)
  TO 'findings/parking-citations/top_blocks.csv';
COPY (SELECT ord AS hour, value AS tickets FROM winner_hours ORDER BY ord)
  TO 'findings/parking-citations/winner_by_hour.csv';
COPY (FROM bar_chart('top_blocks', 'Tickets on the ten most ticketed blocks'))
  TO 'docs/charts/top-blocks.svg' (FORMAT csv, HEADER false, QUOTE '', ESCAPE '', DELIMITER '|');
COPY (FROM hour_chart('winner_hours', 'Tickets on the winning block by hour'))
  TO 'docs/charts/winner-hours.svg' (FORMAT csv, HEADER false, QUOTE '', ESCAPE '', DELIMITER '|');

-- how unusual is it?
SELECT (SELECT count(*) FROM blocks) AS blocks_ticketed,
       (SELECT median(tickets) FROM blocks) AS middle_block,
       (SELECT max(tickets) FROM blocks) AS top_block,
       (SELECT round(100.0 * count(street) / count(*), 1) FROM tickets) AS pct_placed_on_a_block,
       (SELECT round(100.0 * count(*) FILTER (hour(issued) BETWEEN 8 AND 10) / count(*), 1) FROM winner) AS winner_pct_8_to_11am;

-- what the tickets on it are for, and its share of the city's
SELECT violation_desc, count(*) AS tickets, median(fine) AS usual_fine, round(sum(fine)) AS fines,
       round(100.0 * count(*) / any_value(c.n), 1) AS pct_of_city
FROM winner JOIN (SELECT violation_desc, count(*) AS n FROM tickets GROUP BY ALL) c USING (violation_desc)
GROUP BY ALL ORDER BY tickets DESC LIMIT 5;
