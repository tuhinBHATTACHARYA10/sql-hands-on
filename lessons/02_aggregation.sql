-- LESSON 2: Aggregates, GROUP BY, HAVING
-- Aggregates squash many rows into one value: COUNT, SUM, AVG, MIN, MAX.

SELECT COUNT(*) AS products, MIN(price) AS cheapest, MAX(price) AS dearest, AVG(price) AS average
FROM products;

-- COUNT(*) counts rows; COUNT(column) skips NULLs. Compare the two:
SELECT COUNT(*) AS all_customers, COUNT(city) AS customers_with_city FROM customers;

-- GROUP BY makes one result row per group
SELECT category, COUNT(*) AS products, ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category
ORDER BY products DESC;

-- WHERE filters rows BEFORE grouping. HAVING filters groups AFTER.
SELECT customer_id, COUNT(*) AS orders
FROM orders
WHERE status <> 'cancelled'
GROUP BY customer_id
HAVING COUNT(*) >= 6
ORDER BY orders DESC, customer_id;

-- Aggregating an expression: revenue = quantity * unit_price
SELECT SUM(quantity * unit_price) AS total_revenue FROM order_items;

-- Group by several columns
SELECT status, strftime('%Y', order_date) AS year, COUNT(*) AS orders
FROM orders
GROUP BY status, year
ORDER BY year, status;

-- Order of clauses: SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY ... LIMIT
-- Order of execution: FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY -> LIMIT
