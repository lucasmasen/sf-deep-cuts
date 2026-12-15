#!/usr/bin/env python3
"""Fetch an aggregated or column-limited result from DataSF (Socrata SODA API).

Usage:
  python scripts/fetch.py DATASET_ID OUT.csv --select "col1,col2" [--where "..."] [--group "..."] [--limit N]

Prefer server-side aggregation ($select with count(*), $group) so only small
results are downloaded. Output goes to data/raw/ unless you pass another path.
"""
import argparse, csv, io, os, sys, urllib.parse, urllib.request

# data.sfgov.org now 301-redirects to data.sf.gov, so hit the new host directly.
# Override with SODA_HOST if DataSF moves again.
HOST = os.environ.get("SODA_HOST", "data.sf.gov")
BASE = "https://" + HOST + "/resource/{id}.csv"

def fetch(dataset, select=None, where=None, group=None, order=None, limit=50000):
    params = {"$limit": str(limit)}
    if select: params["$select"] = select
    if where: params["$where"] = where
    if group: params["$group"] = group
    if order: params["$order"] = order
    url = BASE.format(id=dataset) + "?" + urllib.parse.urlencode(params)
    req = urllib.request.Request(url, headers={"User-Agent": "sf-deep-cuts"})
    with urllib.request.urlopen(req, timeout=120) as r:
        return r.read().decode("utf-8")

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dataset"); ap.add_argument("out")
    ap.add_argument("--select"); ap.add_argument("--where"); ap.add_argument("--group")
    ap.add_argument("--order"); ap.add_argument("--limit", type=int, default=50000)
    a = ap.parse_args()
    text = fetch(a.dataset, a.select, a.where, a.group, a.order, a.limit)
    with open(a.out, "w", newline="") as f:
        f.write(text)
    print(f"wrote {a.out}: {len(list(csv.reader(io.StringIO(text)))) - 1} rows", file=sys.stderr)

if __name__ == "__main__":
    main()
