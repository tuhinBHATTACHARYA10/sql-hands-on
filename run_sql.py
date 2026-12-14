"""Run a .sql file (or one query) against the sample database and print the results.

    python run_sql.py lessons/01_select_basics.sql
    python run_sql.py -q "SELECT * FROM products LIMIT 5"
    python run_sql.py lessons/08_modifying_data.sql --write   # keep the changes in shop.db

By default everything runs on an in-memory COPY of shop.db, so you can experiment freely.
Use --all to print every row instead of the first 15.
"""
import argparse
import sqlite3
import sys
from pathlib import Path

from setup_db import DB_PATH, build

MAX_ROWS = 15


def format_table(cols, rows, limit):
    shown = rows if limit is None else rows[:limit]
    cells = [[("NULL" if v is None else str(v)) for v in r] for r in shown]
    widths = [max([len(c)] + [len(r[i]) for r in cells]) for i, c in enumerate(cols)]
    line = "+-" + "-+-".join("-" * w for w in widths) + "-+"
    out = [line, "| " + " | ".join(c.ljust(w) for c, w in zip(cols, widths)) + " |", line]
    for r in cells:
        out.append("| " + " | ".join(v.ljust(w) for v, w in zip(r, widths)) + " |")
    out.append(line)
    more = len(rows) - len(shown)
    out.append(f"{len(rows)} row(s)" + (f" ({more} more hidden, use --all)" if more > 0 else ""))
    return "\n".join(out)


def statements(script):
    """Split a script into complete statements (understands strings and triggers)."""
    buf = ""
    for line in script.splitlines(keepends=True):
        buf += line
        if sqlite3.complete_statement(buf):
            if buf.strip():
                yield buf.strip()
            buf = ""
    if buf.strip():
        yield buf.strip()


def has_sql(stmt):
    """True unless the statement is only comments."""
    return any(l.strip() and not l.strip().startswith("--") for l in stmt.splitlines())


def run(con, script, limit):
    for stmt in statements(script):
        if not has_sql(stmt):
            continue
        print("\n>>>", stmt.replace("\n", "\n    "))
        try:
            cur = con.execute(stmt)
            if cur.description:
                cols = [d[0] for d in cur.description]
                print(format_table(cols, cur.fetchall(), limit))
            else:
                print(f"OK ({cur.rowcount} row(s) affected)" if cur.rowcount >= 0 else "OK")
        except sqlite3.Error as e:
            print(f"ERROR: {e}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("file", nargs="?", help=".sql file to run")
    ap.add_argument("-q", "--query", help="run a single query instead of a file")
    ap.add_argument("--write", action="store_true", help="apply changes to shop.db for real")
    ap.add_argument("--all", action="store_true", help="print all rows")
    args = ap.parse_args()
    if not args.file and not args.query:
        ap.error("give a .sql file or use -q")

    if not DB_PATH.exists():
        build().close()
    disk = sqlite3.connect(DB_PATH)
    if args.write:
        con = disk
    else:
        con = sqlite3.connect(":memory:")
        disk.backup(con)
        disk.close()
    con.isolation_level = None  # autocommit: your BEGIN / COMMIT / ROLLBACK statements work as written
    con.execute("PRAGMA foreign_keys = ON")
    script = args.query if args.query else Path(args.file).read_text(encoding="utf-8")
    run(con, script, None if args.all else MAX_ROWS)


if __name__ == "__main__":
    sys.exit(main())
