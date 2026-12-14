-- Solutions for Exercises 2: Aggregation and GROUP BY
-- Try the exercise first! Peeking defeats the point.

-- Q1: How many orders are there in each status? Return status and order_count.
SELECT status, COUNT(*) AS order_count FROM orders GROUP BY status;

-- Q2: Average product price per category, rounded to 2 decimals. Return category and avg_price.
SELECT category, ROUND(AVG(price), 2) AS avg_price FROM products GROUP BY category;

-- Q3: What is the total revenue (quantity * unit_price) across all order items? Return one value.
SELECT SUM(quantity * unit_price) AS revenue FROM order_items;

-- Q4: Which categories have more than 4 products? Return category and the number of products.
SELECT category, COUNT(*) AS n FROM products GROUP BY category HAVING COUNT(*) > 4;

-- Q5: Customers (customer_id) with at least 6 orders, with their order count. Most orders first, ties by customer_id.
SELECT customer_id, COUNT(*) AS orders FROM orders GROUP BY customer_id HAVING COUNT(*) >= 6 ORDER BY orders DESC, customer_id;
