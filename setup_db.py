"""Builds shop.db from data/schema.sql and data/seed.sql.

    python setup_db.py          # create (or recreate) shop.db
"""
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DB_PATH = ROOT / "shop.db"


def build(path=DB_PATH):
    if path.exists():
        path.unlink()
    con = sqlite3.connect(path)
    for f in ("schema.sql", "seed.sql"):
        con.executescript((ROOT / "data" / f).read_text(encoding="utf-8"))
    con.commit()
    return con


if __name__ == "__main__":
    con = build()
    for (t,) in con.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name"):
        n = con.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
        print(f"{t:<14}{n:>5} rows")
    print(f"\nCreated {DB_PATH.name}")
