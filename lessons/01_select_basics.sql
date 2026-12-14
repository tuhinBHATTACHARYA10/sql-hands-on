-- LESSON 1: SELECT basics
-- Run it:  python run_sql.py lessons/01_select_basics.sql
-- Then change the queries and run again. Breaking things is how you learn.

-- Every column of every row (fine for exploring, avoid in real code)
SELECT * FROM products;

-- Pick columns, rename them with AS
SELECT name AS product, price AS price_inr FROM products;

-- Filter rows with WHERE
SELECT name, price FROM products WHERE category = 'Books';

-- Combine conditions: AND, OR, NOT, parentheses
SELECT name, category, price
FROM products
WHERE (category = 'Electronics' OR category = 'Sports') AND price < 3000;

-- IN, BETWEEN (inclusive), LIKE ('%' = any text, '_' = one character)
SELECT name FROM products WHERE category IN ('Books', 'Stationery');
SELECT name, price FROM products WHERE price BETWEEN 500 AND 1000;
SELECT name FROM customers WHERE name LIKE 'A%';

-- Sort and limit. DESC = high to low. Ties can be broken with a second column.
SELECT name, price FROM products ORDER BY price DESC, name LIMIT 5;

-- Skip rows with OFFSET (page 2 of 5-per-page results)
SELECT name, price FROM products ORDER BY price DESC LIMIT 5 OFFSET 5;

-- Remove duplicates
SELECT DISTINCT category FROM products;

-- Expressions in the SELECT list
SELECT name, price, price * 0.18 AS gst, price * 1.18 AS price_with_gst FROM products LIMIT 5;
