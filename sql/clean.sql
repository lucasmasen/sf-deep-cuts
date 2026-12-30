-- Shared first step: load the weekly files and turn "123 EXAMPLE ST" into the block "Example St 100s".
-- House numbers stop here: nothing after this file works with an exact address.
CREATE OR REPLACE TEMP TABLE tickets AS
WITH raw AS (
  SELECT citation_issued_datetime AS issued,
         violation_desc,
         fine_amount AS fine,
         analysis_neighborhood AS neighborhood,
         upper(trim(citation_location)) AS loc
  FROM read_csv('data/raw/citations/*.csv',
                types = {'citation_issued_datetime': 'TIMESTAMP', 'violation': 'VARCHAR', 'fine_amount': 'DOUBLE'})
), split AS (
  SELECT *,
         try_cast(regexp_extract(loc, '^([0-9]+)[A-Z]?\s+\S', 1) AS INTEGER) AS house,
         regexp_replace(loc, '^[0-9]+[A-Z]?\s+', '') AS street_raw
  FROM raw
), named AS (
  SELECT *,
         -- one spelling per street: "07TH ST" and "7TH STREET" are the same place
         regexp_replace(regexp_replace(regexp_replace(regexp_replace(regexp_replace(
           street_raw, '^0+([0-9])', '\1'), '\s+', ' ', 'g'),
           '\bSTREET\b', 'ST'), '\bAVENUE\b', 'AVE'), '\bBOULEVARD\b', 'BLVD') AS street
  FROM split
)
SELECT issued, violation_desc, fine, neighborhood,
       CASE WHEN house IS NOT NULL THEN street END AS street,
       CASE WHEN house IS NOT NULL THEN house // 100 * 100 END AS block
FROM named;

-- "DRUMM ST", 0 -> "Drumm St 0-99"
CREATE OR REPLACE TEMP MACRO block_name(street, block) AS
  array_to_string(list_transform(string_split(street, ' '), lambda w: upper(w[1]) || lower(w[2:])), ' ')
  || ' ' || block || '-' || (block + 99);
