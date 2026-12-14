-- Solutions for Exercises 4: Subqueries and CTEs
-- Try the exercise first! Peeking defeats the point.

-- Q1: Products priced above the average product price. Return name and price.
SELECT name, price FROM products WHERE price > (SELECT AVG(price) FROM products);

-- Q2: Employees earning more than the average salary of their own department. Return name and salary.
SELECT e.name, e.salary FROM employees e WHERE e.salary > (SELECT AVG(salary) FROM employees WHERE dept_id = e.dept_id);

-- Q3: Names of customers who have bought at least one 'Electronics' product (each name once).
SELECT name FROM customers WHERE customer_id IN (SELECT o.customer_id FROM orders o JOIN order_items oi ON oi.order_id = o.order_id JOIN products p ON p.product_id = oi.product_id WHERE p.category = 'Electronics');

-- Q4: Using a CTE for order totals, list orders whose total is above 10000. Return order_id and total.
WITH order_totals AS (SELECT order_id, SUM(quantity * unit_price) AS total FROM order_items GROUP BY order_id) SELECT order_id, total FROM order_totals WHERE total > 10000;

-- Q5: Which customer has spent the most (ignoring cancelled orders)? Return name and total spent.
WITH spend AS (SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS total FROM orders o JOIN order_items oi ON oi.order_id = o.order_id WHERE o.status <> 'cancelled' GROUP BY o.customer_id) SELECT c.name, s.total FROM spend s JOIN customers c ON c.customer_id = s.customer_id ORDER BY s.total DESC LIMIT 1;
