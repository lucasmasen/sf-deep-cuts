-- Which days does the city nearly stop writing tickets, and which weekday is worst?
-- Run from the repo root: duckdb < findings/quietest-day/query.sql
.read sql/clean.sql
.read sql/chart.sql

CREATE TEMP TABLE days AS
SELECT issued::DATE AS day, dayname(issued) AS weekday, count(*) AS tickets, round(sum(fine)) AS fines
FROM tickets GROUP BY ALL;

CREATE TEMP TABLE holidays(day, holiday) AS
VALUES (DATE '2025-12-25', 'Christmas'), (DATE '2026-01-01', 'New Year''s Day'), (DATE '2026-11-26', 'Thanksgiving');

-- compare each day with the middle day for its own weekday, so a Sunday is only judged against Sundays
CREATE TEMP TABLE compared AS
SELECT day, weekday, holiday, tickets, fines, median(tickets) OVER (PARTITION BY weekday) AS usual,
       round(100.0 * tickets / usual, 1) AS pct_of_usual
FROM days LEFT JOIN holidays USING (day);

CREATE TEMP TABLE quietest AS
SELECT row_number() OVER (ORDER BY tickets) AS ord,
       coalesce(holiday, dayname(day)[1:3]) || ', ' || strftime(day, '%b %-d') AS label, tickets AS value
FROM compared QUALIFY ord <= 6;

COPY (SELECT * FROM compared ORDER BY day) TO 'findings/quietest-day/by_day.csv';
COPY (FROM bar_chart('quietest', 'The six days with the fewest tickets'))
  TO 'docs/charts/quietest-days.svg' (FORMAT csv, HEADER false, QUOTE '', ESCAPE '', DELIMITER '|');

SELECT * FROM compared ORDER BY pct_of_usual LIMIT 8;
SELECT * FROM compared ORDER BY tickets DESC LIMIT 3;
SELECT weekday, median(tickets) AS middle_day FROM days GROUP BY ALL ORDER BY middle_day DESC;
