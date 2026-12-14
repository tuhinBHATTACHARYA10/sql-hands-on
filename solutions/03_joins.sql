-- Solutions for Exercises 3: Joins
-- Try the exercise first! Peeking defeats the point.

-- Q1: List every order_id together with the name of the customer who placed it.
SELECT o.order_id, c.name FROM orders o JOIN customers c ON c.customer_id = o.customer_id;

-- Q2: Which customers have never placed an order? Return their names.
SELECT c.name FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id WHERE o.order_id IS NULL;

-- Q3: Which product names have never been sold?
SELECT p.name FROM products p LEFT JOIN order_items oi ON oi.product_id = p.product_id WHERE oi.order_item_id IS NULL;

-- Q4: Revenue per product category, ignoring cancelled orders. Return category and revenue.
SELECT p.category, SUM(oi.quantity * oi.unit_price) AS revenue FROM order_items oi JOIN orders o ON o.order_id = oi.order_id JOIN products p ON p.product_id = oi.product_id WHERE o.status <> 'cancelled' GROUP BY p.category;

-- Q5: Every department's name with its number of employees, including departments with none.
SELECT d.name, COUNT(e.emp_id) AS employees FROM departments d LEFT JOIN employees e ON e.dept_id = d.dept_id GROUP BY d.dept_id, d.name;
