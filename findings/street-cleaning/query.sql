-- How much of the city's ticketing is street cleaning, when does it happen, and where?
-- Run from the repo root: duckdb < findings/street-cleaning/query.sql
.read sql/clean.sql
.read sql/chart.sql

CREATE TEMP VIEW cleaning AS SELECT * FROM tickets WHERE violation_desc = 'STR CLEAN';

SELECT count(*) FILTER (violation_desc = 'STR CLEAN') AS cleaning_tickets,
       round(100.0 * count(*) FILTER (violation_desc = 'STR CLEAN') / count(*), 1) AS pct_of_tickets,
       round(sum(fine) FILTER (violation_desc = 'STR CLEAN')) AS cleaning_fines,
       round(100.0 * sum(fine) FILTER (violation_desc = 'STR CLEAN') / sum(fine), 1) AS pct_of_fines
FROM tickets;

CREATE TEMP TABLE hours AS
SELECT hour(issued) AS ord, count(*) AS value FROM cleaning GROUP BY ALL;

CREATE TEMP TABLE hoods AS
SELECT row_number() OVER (ORDER BY n DESC) AS ord, neighborhood AS label, n AS value, fines, pct_of_its_tickets
FROM (
  SELECT neighborhood, count(*) FILTER (violation_desc = 'STR CLEAN') AS n,
         round(sum(fine) FILTER (violation_desc = 'STR CLEAN')) AS fines,
         round(100.0 * n / count(*), 1) AS pct_of_its_tickets
  FROM tickets WHERE neighborhood IS NOT NULL GROUP BY ALL
) WHERE n > 0;
CREATE TEMP VIEW top_hoods AS SELECT * FROM hoods WHERE ord <= 10;

COPY (SELECT ord AS hour, value AS tickets FROM hours ORDER BY ord) TO 'findings/street-cleaning/by_hour.csv';
COPY (SELECT label AS neighborhood, value AS tickets, fines, pct_of_its_tickets FROM hoods ORDER BY ord)
  TO 'findings/street-cleaning/by_neighborhood.csv';
COPY (FROM hour_chart('hours', 'Street cleaning tickets by hour'))
  TO 'docs/charts/cleaning-hours.svg' (FORMAT csv, HEADER false, QUOTE '', ESCAPE '', DELIMITER '|');
COPY (FROM bar_chart('top_hoods', 'Street cleaning tickets by neighborhood'))
  TO 'docs/charts/cleaning-neighborhoods.svg' (FORMAT csv, HEADER false, QUOTE '', ESCAPE '', DELIMITER '|');

SELECT round(100.0 * count(*) FILTER (hour(issued) BETWEEN 6 AND 9) / count(*), 1) AS pct_6_to_10am,
       round(100.0 * count(*) FILTER (hour(issued) < 6) / count(*), 1) AS pct_midnight_to_6am
FROM cleaning;
