-- LESSON 5: Window functions
-- Like GROUP BY, but rows are NOT collapsed: each row keeps its own line and also sees
-- a calculation over a "window" of related rows.  Syntax:  func() OVER (PARTITION BY ... ORDER BY ...)

-- Average salary of the department shown next to every employee
SELECT name, dept_id, salary,
       ROUND(AVG(salary) OVER (PARTITION BY dept_id)) AS dept_avg,
       salary - ROUND(AVG(salary) OVER (PARTITION BY dept_id)) AS vs_avg
FROM employees
ORDER BY dept_id, salary DESC;

-- Ranking: ROW_NUMBER (1,2,3,4), RANK (1,2,2,4), DENSE_RANK (1,2,2,3)
SELECT name, dept_id, salary,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn,
       RANK()       OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rnk
FROM employees
ORDER BY dept_id, rn;

-- Top-N per group: rank in a CTE, then filter (you can't use WHERE on a window function directly)
WITH ranked AS (
    SELECT name, dept_id, salary,
           ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS rn
    FROM employees
)
SELECT name, dept_id, salary FROM ranked WHERE rn <= 2 ORDER BY dept_id, rn;

-- Running total: SUM() OVER (ORDER BY ...)
WITH monthly AS (
    SELECT strftime('%Y-%m', order_date) AS month,
           ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'cancelled'
    GROUP BY month
)
SELECT month, revenue, ROUND(SUM(revenue) OVER (ORDER BY month), 2) AS running_total
FROM monthly
ORDER BY month
LIMIT 12;

-- LAG / LEAD look at the previous / next row in the window
SELECT customer_id, order_id, order_date,
       LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS previous_order
FROM orders
ORDER BY customer_id, order_date, order_id
LIMIT 12;

-- NTILE splits rows into equal buckets (4 = quartiles)
SELECT name, price, NTILE(4) OVER (ORDER BY price) AS price_quartile
FROM products
ORDER BY price;
