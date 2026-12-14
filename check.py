"""Auto-checker for the exercises.

    python check.py            # check every exercise file
    python check.py 03         # check only exercises/03_*.sql
    python check.py 03 --show  # also print the question and your result for failures

How it works: each exercises/NN_*.sql file has questions marked "-- Q1:", "-- Q2:" ...
Write your query under each question. The checker runs your query and the reference
solution (solutions/NN_*.sql) on a fresh copy of the database and compares the rows.
Column names don't matter. Row order matters only if the solution uses ORDER BY.
"""
import re
import sqlite3
import sys
from pathlib import Path

from setup_db import DB_PATH, build

ROOT = Path(__file__).resolve().parent
MARK = re.compile(r"^-- Q(\d+):", re.M)


def parse(path):
    """Return {n: (question_text, query_text)} from an exercise or solution file."""
    text = path.read_text(encoding="utf-8")
    parts = MARK.split(text)          # [preamble, n1, body1, n2, body2, ...]
    out = {}
    for i in range(1, len(parts), 2):
        n, body = int(parts[i]), parts[i + 1]
        lines = body.splitlines()
        q_lines, sql_lines = [lines[0].strip()] if lines else [""], []
        for ln in lines[1:]:
            if ln.lstrip().startswith("--"):
                if not ln.lstrip().lower().startswith("-- hint"):
                    q_lines.append(ln.lstrip("- ").strip())
            else:
                sql_lines.append(ln)
        question = " ".join(q_lines).strip()
        out[n] = (question, "\n".join(sql_lines).strip())
    return out


def norm(v):
    return round(v, 2) if isinstance(v, float) else v


def run_query(con, sql):
    cur = con.execute(sql)
    return [tuple(norm(v) for v in r) for r in cur.fetchall()]


def sort_key(row):
    return tuple((v is None, str(v)) for v in row)


def get_con():
    if not DB_PATH.exists():
        build().close()
    disk = sqlite3.connect(DB_PATH)
    con = sqlite3.connect(":memory:")
    disk.backup(con)
    disk.close()
    return con


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    show = "--show" in sys.argv
    prefix = args[0] if args else ""
    files = sorted(p for p in (ROOT / "exercises").glob("*.sql") if p.name.startswith(prefix))
    if not files:
        print("No exercise files found.")
        return 1

    passed = failed = todo = 0
    for ex_path in files:
        sol_path = ROOT / "solutions" / ex_path.name
        exercises, solutions = parse(ex_path), parse(sol_path)
        print(f"\n{ex_path.name}")
        for n in sorted(exercises):
            question, mine = exercises[n]
            _, ref = solutions[n]
            label = f"  Q{n:<2}"
            if not mine:
                print(f"{label} TODO")
                todo += 1
                continue
            try:
                expected = run_query(get_con(), ref)
                got = run_query(get_con(), mine)
            except sqlite3.Error as e:
                print(f"{label} ERROR  {e}")
                failed += 1
                continue
            ordered = "order by" in ref.lower()
            ok = got == expected if ordered else sorted(got, key=sort_key) == sorted(expected, key=sort_key)
            if ok:
                print(f"{label} PASS")
                passed += 1
            else:
                print(f"{label} FAIL  expected {len(expected)} row(s), got {len(got)}")
                failed += 1
                if show:
                    print(f"       Question: {question}")
                    print(f"       Yours   : {got[:3]}")
                    print(f"       Expected: {expected[:3]}")
    print(f"\n{passed} passed, {failed} failed, {todo} to do")
    return 0 if failed == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
