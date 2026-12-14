-- LESSON 3: JOINs
-- A join glues rows from two tables together where a condition matches.

-- INNER JOIN: only rows that match on both sides
SELECT o.order_id, o.order_date, c.name AS customer
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id
LIMIT 10;

-- Join three tables: what did each order contain?
SELECT o.order_id, p.name AS product, oi.quantity, oi.unit_price
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
WHERE o.order_id = 1;

-- LEFT JOIN keeps every row from the left table, with NULLs where nothing matches.
-- Customers and how many orders they placed (including zero):
SELECT c.name, COUNT(o.order_id) AS orders
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY orders, c.name
LIMIT 10;

-- The "anti-join": LEFT JOIN + IS NULL finds rows with NO match.
-- Customers who never ordered:
SELECT c.name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Revenue per category (join + group)
SELECT p.category, ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- CROSS JOIN pairs every row with every row (rarely what you want, but good to see once)
SELECT d.name AS department, e.name AS employee
FROM (SELECT name FROM departments LIMIT 2) d
CROSS JOIN (SELECT name FROM employees LIMIT 3) e;
