-- Exercises 3: Joins
-- Write your query under each question, then run:  python check.py 03
-- Leave a question empty to skip it (it shows as TODO).
-- Database tables: departments, employees, customers, products, orders, order_items (see data/schema.sql)

-- Q1: List every order_id together with the name of the customer who placed it.
-- Hint: JOIN customers ON ...



-- Q2: Which customers have never placed an order? Return their names.
-- Hint: LEFT JOIN, then keep rows where the orders side IS NULL



-- Q3: Which product names have never been sold?
-- Hint: same anti-join pattern, products -> order_items



-- Q4: Revenue per product category, ignoring cancelled orders. Return category and revenue.
-- Hint: join order_items, orders and products



-- Q5: Every department's name with its number of employees, including departments with none.
-- Hint: LEFT JOIN + COUNT(column), not COUNT(*)
