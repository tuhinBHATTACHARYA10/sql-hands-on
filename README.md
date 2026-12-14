# SQL Hands-On

Learn SQL by running real queries against a sample database, not by reading about it.
Everything runs with plain Python 3 (SQLite is built in), so there is nothing to install.

## The sample data

A small online shop plus a company org chart:

| Table | What it holds |
|---|---|
| `customers` | 40 customers (a few with no city, on purpose) |
| `products` | 25 products in 6 categories |
| `orders` | 180 orders with a status |
| `order_items` | 446 line items (which products were in which order) |
| `employees` | 30 employees with managers (self-referencing) |
| `departments` | 8 departments (one has no employees, on purpose) |

The data has deliberate quirks (NULLs, a never-sold product, customers who never ordered) so that
the tricky parts of SQL actually show up. See `data/schema.sql` for the full structure.

## Quick start

```bash
python setup_db.py                                  # builds shop.db
python run_sql.py -q "SELECT * FROM products LIMIT 5"
python run_sql.py lessons/01_select_basics.sql      # run a whole lesson
```

`run_sql.py` works on a throwaway copy, so you can't break the database. Add `--write` to keep changes,
or `--all` to print every row. Re-run `python setup_db.py` any time to reset.

## How to use this repo

1. **Learn.** Run a lesson in `lessons/`, read the comments, then edit the queries and run it again.
2. **Practise.** Open the matching file in `exercises/`, write your query under each question.
3. **Check.** `python check.py 03` tells you PASS / FAIL for each question. Add `--show` to see
   your result next to the expected one.
4. **Stuck?** The answers are in `solutions/`. Try for a while before looking.

| # | Lesson | Exercises |
|---|---|---|
| 1 | SELECT, WHERE, ORDER BY, LIMIT | 5 |
| 2 | Aggregates, GROUP BY, HAVING | 5 |
| 3 | INNER / LEFT JOIN, anti-joins | 5 |
| 4 | Subqueries, CTEs, recursive CTEs | 5 |
| 5 | Window functions (RANK, LAG, running totals) | 4 |
| 6 | NULLs, CASE, text and date functions | 5 |
| 7 | Self joins, UNION / INTERSECT / EXCEPT | 4 |
| 8 | INSERT, UPDATE, DELETE, transactions | (try it in the lesson) |
| 9 | CREATE TABLE, constraints, indexes, views | (try it in the lesson) |

Lessons 8 and 9 deliberately include a few statements that fail (constraint violations).
Seeing the error message is the point.

## Tips

- Use the interactive shell too: `sqlite3 shop.db` (if installed), DB Browser for SQLite, or the
  SQLite Viewer extension in VS Code.
- Write a query in small steps: start with `SELECT *`, add the join, then the filter, then the grouping.
- If a join returns too many or too few rows, `COUNT(*)` before and after the join to see what changed.

## Project layout

```
data/            schema.sql and seed.sql (the sample database)
lessons/         runnable lesson files with explanations
exercises/       questions with blank spaces for your answers
solutions/       reference answers
setup_db.py      builds shop.db
run_sql.py       runs a .sql file or a single query
check.py         grades your exercise answers
tools/           script that generated seed.sql (only needed to change the data)
```

## Ideas to extend this

- Add your own questions to the exercise files (`-- Q6:` ...) and solutions with the same number.
- Add a `projects/` folder with a bigger analysis (cohort retention, best customers, sales dashboard).
- Port the schema to PostgreSQL or MySQL and note what changes.

## License

MIT
