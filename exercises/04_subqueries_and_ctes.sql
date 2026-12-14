-- Exercises 4: Subqueries and CTEs
-- Write your query under each question, then run:  python check.py 04
-- Leave a question empty to skip it (it shows as TODO).
-- Database tables: departments, employees, customers, products, orders, order_items (see data/schema.sql)

-- Q1: Products priced above the average product price. Return name and price.
-- Hint: subquery in WHERE



-- Q2: Employees earning more than the average salary of their own department. Return name and salary.
-- Hint: correlated subquery



-- Q3: Names of customers who have bought at least one 'Electronics' product (each name once).
-- Hint: IN or EXISTS, or JOIN with DISTINCT



-- Q4: Using a CTE for order totals, list orders whose total is above 10000. Return order_id and total.
-- Hint: WITH order_totals AS (...)



-- Q5: Which customer has spent the most (ignoring cancelled orders)? Return name and total spent.
-- Hint: CTE of spend per customer, then ORDER BY ... LIMIT 1
