#!/usr/bin/env python3
"""Download a date range of SFMTA parking citations, one file a week, into data/raw/citations/ (not committed).

Usage: python3 scripts/fetch_citations.py 2025-12-01 2026-12-01      (from this day up to, not including, that day)

License plates and citation numbers are never asked for, so they never reach this computer. A week already on
disk is not fetched again. About 130 MB for a year. Standard library only.
"""
import concurrent.futures, csv, datetime as dt, gzip, io, os, sys, time, urllib.parse, urllib.request
URL = "https://data.sf.gov/resource/ab4h-6ztd.csv"
COLS = "citation_issued_datetime,violation,violation_desc,citation_location,fine_amount,analysis_neighborhood"
OUT = os.path.join(os.path.dirname(__file__), "..", "data", "raw", "citations")
LIMIT = 200000

def week(a, b):
    path = os.path.join(OUT, f"{a}.csv")
    if os.path.exists(path): return a, -1
    q = {"$select": COLS, "$where": f"citation_issued_datetime >= '{a}T00:00:00' and citation_issued_datetime < '{b}T00:00:00'",
         "$order": "citation_issued_datetime,citation_number", "$limit": LIMIT}
    req = urllib.request.Request(URL + "?" + urllib.parse.urlencode(q), headers={"User-Agent": "sf-deep-cuts", "Accept-Encoding": "gzip"})
    for tries in range(4):
        try:
            with urllib.request.urlopen(req, timeout=120) as r:
                body = r.read()
                if r.headers.get("Content-Encoding") == "gzip": body = gzip.decompress(body)
            break
        except OSError:
            if tries == 3: raise
            time.sleep(3 * (tries + 1))
    rows = sum(1 for _ in csv.reader(io.StringIO(body.decode()))) - 1
    if rows >= LIMIT: raise SystemExit(f"{a}: hit the row limit, the week is cut short")
    with open(path + ".part", "wb") as f: f.write(body)
    os.replace(path + ".part", path)
    return a, rows

if __name__ == "__main__":
    a, end = (dt.date.fromisoformat(v) for v in sys.argv[1:3]); os.makedirs(OUT, exist_ok=True); spans = []
    while a < end: b = min(a + dt.timedelta(days=7), end); spans.append((a, b)); a = b
    with concurrent.futures.ThreadPoolExecutor(4) as ex: got = list(ex.map(lambda s: week(*s), spans))
    print(f"{len(got)} weeks, {sum(n for _, n in got if n > 0):,} rows downloaded, {sum(n < 0 for _, n in got)} weeks already here")
