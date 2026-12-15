#!/usr/bin/env python3
"""Draw a simple horizontal bar chart from a small derived CSV.

Usage:
  python scripts/chart.py IN.csv OUT.png --label COL --value COL --title "..." [--top 15]

Plain matplotlib, one colour, labelled bars, readable on a phone. Use it on the
small derived tables under findings/<name>/, never on raw downloads.
"""
import argparse
import csv
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("csv_in"); ap.add_argument("png_out")
    ap.add_argument("--label", required=True); ap.add_argument("--value", required=True)
    ap.add_argument("--title", required=True); ap.add_argument("--top", type=int, default=15)
    ap.add_argument("--source", default="Source: DataSF (data.sfgov.org)")
    a = ap.parse_args()

    with open(a.csv_in, newline="") as f:
        rows = [(r[a.label], float(r[a.value])) for r in csv.DictReader(f)]
    rows = sorted(rows, key=lambda r: r[1], reverse=True)[: a.top][::-1]

    fig, ax = plt.subplots(figsize=(8, 0.4 * len(rows) + 1.6), dpi=150)
    bars = ax.barh([r[0] for r in rows], [r[1] for r in rows], color="#1f6f8b")
    ax.bar_label(bars, labels=[f"{v:,.0f}" for _, v in rows], padding=3, fontsize=8)
    ax.set_title(a.title, loc="left", fontsize=12, fontweight="bold")
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    ax.margins(x=0.12)
    fig.text(0.01, 0.01, a.source, fontsize=7, color="#555")
    fig.tight_layout(rect=(0, 0.03, 1, 1))
    fig.savefig(a.png_out)
    print(f"wrote {a.png_out}")


if __name__ == "__main__":
    main()
