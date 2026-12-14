-- Solutions for Exercises 6: NULLs, CASE and functions
-- Try the exercise first! Peeking defeats the point.

-- Q1: Names of customers with no city recorded.
SELECT name FROM customers WHERE city IS NULL;

-- Q2: Customer name and city, showing 'Unknown' where the city is missing.
SELECT name, COALESCE(city, 'Unknown') AS city FROM customers;

-- Q3: Label each product: 'budget' under 1000, 'mid' from 1000 up to 2999, 'premium' from 3000. Return name and tier.
SELECT name, CASE WHEN price < 1000 THEN 'budget' WHEN price < 3000 THEN 'mid' ELSE 'premium' END AS tier FROM products;

-- Q4: Number of orders per year. Return year (text) and orders.
SELECT strftime('%Y', order_date) AS year, COUNT(*) AS orders FROM orders GROUP BY year;

-- Q5: Product names longer than 15 characters, with their length.
SELECT name, LENGTH(name) AS len FROM products WHERE LENGTH(name) > 15;
