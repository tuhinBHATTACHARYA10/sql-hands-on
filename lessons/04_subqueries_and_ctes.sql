-- LESSON 4: Subqueries and CTEs

-- A subquery that returns ONE value can be used like a number
SELECT name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- A subquery that returns a LIST works with IN
SELECT name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders WHERE status = 'cancelled');

-- EXISTS: "is there at least one matching row?" Often faster and NULL-safe.
SELECT c.name
FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id AND o.status = 'delivered');

-- Correlated subquery: the inner query refers to the outer row.
-- Employees earning above their own department's average:
SELECT e.name, e.dept_id, e.salary
FROM employees e
WHERE e.salary > (SELECT AVG(salary) FROM employees WHERE dept_id = e.dept_id)
ORDER BY e.dept_id, e.salary DESC;

-- A subquery in FROM acts like a temporary table
SELECT category, ROUND(AVG(price), 2) AS avg_price
FROM (SELECT category, price FROM products WHERE stock > 0)
GROUP BY category;

-- CTE (WITH ...): name a subquery so the main query reads top to bottom
WITH order_totals AS (
    SELECT order_id, SUM(quantity * unit_price) AS total
    FROM order_items
    GROUP BY order_id
)
SELECT o.order_id, o.order_date, t.total
FROM orders o
JOIN order_totals t ON t.order_id = o.order_id
WHERE t.total > 10000
ORDER BY t.total DESC;

-- Chain CTEs: build the answer in small steps
WITH order_totals AS (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'cancelled'
    GROUP BY o.customer_id
),
ranked AS (
    SELECT customer_id, total FROM order_totals ORDER BY total DESC LIMIT 3
)
SELECT c.name, r.total
FROM ranked r
JOIN customers c ON c.customer_id = r.customer_id
ORDER BY r.total DESC;

-- Recursive CTE: walk a hierarchy. Everyone who reports (directly or not) to Rohit Verma (emp 2):
WITH RECURSIVE team(emp_id, name, level) AS (
    SELECT emp_id, name, 0 FROM employees WHERE emp_id = 2
    UNION ALL
    SELECT e.emp_id, e.name, t.level + 1
    FROM employees e
    JOIN team t ON e.manager_id = t.emp_id
)
SELECT name, level FROM team ORDER BY level, name;
