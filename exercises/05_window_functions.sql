-- Exercises 5: Window functions
-- Write your query under each question, then run:  python check.py 05
-- Leave a question empty to skip it (it shows as TODO).
-- Database tables: departments, employees, customers, products, orders, order_items (see data/schema.sql)

-- Q1: For each employee show name, dept_id, salary and their salary rank inside the department (1 = highest), using RANK().
-- Hint: RANK() OVER (PARTITION BY ... ORDER BY ...)



-- Q2: Top earner in each department. Return name and dept_id.
-- Hint: ROW_NUMBER() in a CTE, then WHERE rn = 1



-- Q3: Monthly revenue of non-cancelled orders with a running total. Return month (YYYY-MM), revenue, running_total, ordered by month.
-- Hint: group by month in a CTE, then SUM(revenue) OVER (ORDER BY month)



-- Q4: For every order show customer_id, order_id, order_date and the date of that customer's previous order (NULL for their first). Order by customer_id, order_date, order_id.
-- Hint: LAG(order_date) OVER (PARTITION BY ... ORDER BY order_date, order_id)
