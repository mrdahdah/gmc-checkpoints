"""Run DQL/schema.sql and DQL/queries.sql against an in-memory SQLite DB and
check the results. The SQL files are MySQL; the few MySQL-only functions are
translated to SQLite equivalents before execution (see translate()).

Usage:  python DQL/tests/test_queries.py
"""
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def translate(sql: str) -> str:
    sql = re.sub(r"DATE_SUB\(CURDATE\(\), INTERVAL (\d+) MONTH\)",
                 r"date('now', '-\1 months')", sql)
    sql = re.sub(r"\bYEAR\(([^()]+(?:\([^()]*\))?[^()]*)\)",
                 r"CAST(strftime('%Y', \1) AS INTEGER)", sql)
    sql = re.sub(r"\bMONTH\(([^()]+(?:\([^()]*\))?[^()]*)\)",
                 r"CAST(strftime('%m', \1) AS INTEGER)", sql)
    return sql


def statements(text: str):
    text = re.sub(r"--[^\n]*", "", text)
    return [s.strip() for s in text.split(";") if s.strip()]


def main() -> int:
    db = sqlite3.connect(":memory:")
    for stmt in statements((ROOT / "schema.sql").read_text(encoding="utf8")):
        db.execute(translate(stmt))
    queries = [translate(s) for s in
               statements((ROOT / "queries.sql").read_text(encoding="utf8"))]
    assert len(queries) == 10, f"expected 10 queries, got {len(queries)}"
    rows = [db.execute(q).fetchall() for q in queries]

    expected = {
        0: lambda r: len(r) == 6,                                    # Q1
        1: lambda r: sorted(x[0] for x in r) ==                      # Q2
            sorted(["Laptop Pro 15", "Smartphone X", "Tablet Air", "Office Chair"]),
        2: lambda r: [x[0] for x in r][:2] == [104, 101]             # Q3
            and [x[3] for x in r] == sorted((x[3] for x in r), reverse=True),
        3: lambda r: r[0][0] == 12 and r[0][2] == 12500 and r[0][3] == 80,  # Q4a
        4: lambda r: dict(r) == {101: 2, 102: 2, 103: 3, 104: 1,     # Q4b
                                 105: 1, 106: 2, 107: 1},
        5: lambda r: dict(r) == {1: 4, 2: 3, 3: 3},                  # Q5 (>2 orders)
        6: lambda r: dict(r) == {1: 2, 2: 1, 3: 3, 7: 1, 12: 1},     # Q6 (2020 by month)
        7: lambda r: len(r) == 12 and all(len(x) == 3 for x in r),   # Q7
        8: lambda r: len(r) == 2 and all(x[0] in (3, 4) for x in r), # Q8 (3 months ago)
        9: lambda r: sorted(x[0] for x in r) == [5, 6],              # Q9 (never ordered)
    }
    failed = 0
    for i, check in expected.items():
        ok = check(rows[i])
        failed += not ok
        print(f"{'PASS' if ok else 'FAIL'} query {i + 1}: {rows[i]}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
