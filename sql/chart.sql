-- The charts are drawn by SQL too: each macro turns a table into the text of an SVG picture.
-- Both expect columns: ord (order to draw in), label, value.
CREATE OR REPLACE TEMP MACRO svg_open(w, h, title) AS
  '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ' || w || ' ' || h || '" role="img" aria-label="' || title || '">'
  || '<style>.s{fill:#fff}.b{fill:#257de0}.t{fill:#191919}.m{fill:#666}.g{stroke:#ddd}text{font:12px system-ui,sans-serif}'
  || '@media(prefers-color-scheme:dark){.s{fill:#191919}.b{fill:#338ced}.t{fill:#efefef}.m{fill:#9c9c9c}.g{stroke:#3a3a3a}}</style>'
  || '<rect class="s" width="' || w || '" height="' || h || '"/>';

-- a bar with a square start and a rounded end, pointing right or up
CREATE OR REPLACE TEMP MACRO bar_right(x, y, len, thick) AS
  '<path class="b" d="M' || x || ' ' || y || 'h' || greatest(len - 4, 0) || 'q4 0 4 4v' || (thick - 8) || 'q0 4 -4 4h-' || greatest(len - 4, 0) || 'z">';
CREATE OR REPLACE TEMP MACRO bar_up(x, base, len, thick) AS
  '<path class="b" d="M' || x || ' ' || base || 'v-' || greatest(len - 3, 0) || 'q0 -' || least(len, 3) || ' 3 -' || least(len, 3)
  || 'h' || (thick - 6) || 'q3 0 3 ' || least(len, 3) || 'v' || greatest(len - 3, 0) || 'z">';

-- horizontal bars, one row each, value at the tip
CREATE OR REPLACE TEMP MACRO bar_chart(tbl, title) AS TABLE
  WITH r AS (
    SELECT label, value, row_number() OVER (ORDER BY ord) - 1 AS i,
           round(225.0 * value / max(value) OVER (), 1) AS len
    FROM query_table(tbl)
  )
  SELECT svg_open(480, count(*) * 26 + 8, title) || string_agg(
           '<text class="t" x="196" y="' || (i * 26 + 21) || '" text-anchor="end">' || label || '</text>'
           || bar_right(204, i * 26 + 9, len, 16) || '<title>' || label || ': ' || format('{:,}', value) || '</title></path>'
           || '<text class="m" x="' || (210 + len) || '" y="' || (i * 26 + 21) || '">' || format('{:,}', value) || '</text>',
           '' ORDER BY i) || '</svg>' AS svg
  FROM r;

-- one column per hour of the day; only the tallest gets a number
CREATE OR REPLACE TEMP MACRO hour_chart(tbl, title) AS TABLE
  WITH h AS (
    SELECT range AS hour, coalesce(value, 0) AS value,
           CASE WHEN range = 0 THEN '12am' WHEN range < 12 THEN range || 'am' WHEN range = 12 THEN 'noon' ELSE (range - 12) || 'pm' END AS name
    FROM range(24) LEFT JOIN query_table(tbl) ON ord = range
  ), r AS (
    SELECT *, round(140.0 * value / max(value) OVER (), 1) AS len, value = max(value) OVER () AS top FROM h
  )
  SELECT svg_open(480, 200, title) || '<path class="g" d="M12 170h456"/>' || string_agg(
           bar_up(hour * 19 + 14, 170, len, 14) || '<title>' || name || ': ' || format('{:,}', value) || '</title></path>'
           || CASE WHEN top THEN '<text class="t" text-anchor="middle" x="' || (hour * 19 + 21) || '" y="' || (164 - len) || '">' || format('{:,}', value) || '</text>' ELSE '' END
           || CASE WHEN hour % 3 = 0 THEN '<text class="m" text-anchor="middle" x="' || (hour * 19 + 21) || '" y="188">' || name || '</text>' ELSE '' END,
           '' ORDER BY hour) || '</svg>' AS svg
  FROM r;
