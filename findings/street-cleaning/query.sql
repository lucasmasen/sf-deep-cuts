-- NOT RUN YET (data.sfgov.org unreachable from the sandbox).
-- Draft: which neighborhood pays the most in street-cleaning tickets per car.
-- Expects data/raw/street_cleaning_by_hood.csv, aggregated server-side
-- (violation = street cleaning only; no plates, no addresses):
--   columns: neighborhood, tickets, total_fine
-- Cars per neighborhood needs a second, separately sourced table (e.g. ACS
-- vehicles available by tract mapped to neighborhood); pick it and confirm the
-- schema before running. Per-car figures are estimates, not exact.
-- data/raw/cars_by_hood.csv columns: neighborhood, cars
SELECT t.neighborhood,
       t.tickets,
       t.total_fine,
       c.cars,
       round(t.total_fine / c.cars, 2) AS fine_per_car
FROM read_csv_auto('data/raw/street_cleaning_by_hood.csv') t
JOIN read_csv_auto('data/raw/cars_by_hood.csv') c USING (neighborhood)
WHERE c.cars >= 1000
ORDER BY fine_per_car DESC;
