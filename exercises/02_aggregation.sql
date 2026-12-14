-- Exercises 2: Aggregation and GROUP BY
-- Write your query under each question, then run:  python check.py 02
-- Leave a question empty to skip it (it shows as TODO).
-- Database tables: departments, employees, customers, products, orders, order_items (see data/schema.sql)

-- Q1: How many orders are there in each status? Return status and order_count.
-- Hint: GROUP BY status



-- Q2: Average product price per category, rounded to 2 decimals. Return category and avg_price.
-- Hint: ROUND(AVG(...), 2)



-- Q3: What is the total revenue (quantity * unit_price) across all order items? Return one value.
-- Hint: SUM of an expression



-- Q4: Which categories have more than 4 products? Return category and the number of products.
-- Hint: HAVING filters groups



-- Q5: Customers (customer_id) with at least 6 orders, with their order count. Most orders first, ties by customer_id.
-- Hint: GROUP BY customer_id, HAVING, two-column ORDER BY
