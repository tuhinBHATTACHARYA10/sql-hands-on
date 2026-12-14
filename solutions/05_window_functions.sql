-- Solutions for Exercises 5: Window functions
-- Try the exercise first! Peeking defeats the point.

-- Q1: For each employee show name, dept_id, salary and their salary rank inside the department (1 = highest), using RANK().
SELECT name, dept_id, salary, RANK() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk FROM employees;

-- Q2: Top earner in each department. Return name and dept_id.
WITH ranked AS (SELECT name, dept_id, ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn FROM employees) SELECT name, dept_id FROM ranked WHERE rn = 1;

-- Q3: Monthly revenue of non-cancelled orders with a running total. Return month (YYYY-MM), revenue, running_total, ordered by month.
WITH monthly AS (SELECT strftime('%Y-%m', o.order_date) AS month, SUM(oi.quantity * oi.unit_price) AS revenue FROM orders o JOIN order_items oi ON oi.order_id = o.order_id WHERE o.status <> 'cancelled' GROUP BY month) SELECT month, revenue, SUM(revenue) OVER (ORDER BY month) AS running_total FROM monthly ORDER BY month;

-- Q4: For every order show customer_id, order_id, order_date and the date of that customer's previous order (NULL for their first). Order by customer_id, order_date, order_id.
SELECT customer_id, order_id, order_date, LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS previous_order FROM orders ORDER BY customer_id, order_date, order_id;
