-- LESSON 6: NULLs, CASE, and built-in functions

-- NULL means "unknown". It is never equal to anything, not even another NULL.
SELECT name FROM customers WHERE city = NULL;      -- returns nothing (a classic mistake)
SELECT name FROM customers WHERE city IS NULL;     -- correct

-- COALESCE returns the first non-NULL value
SELECT name, COALESCE(city, 'Unknown') AS city FROM customers WHERE customer_id IN (10, 11, 22);

-- NULL poisons arithmetic and comparisons: NULL + 1 is NULL.  NULLIF avoids divide-by-zero:
SELECT 10 / NULLIF(0, 0) AS safe_division;

-- CASE is SQL's if/else
SELECT name, price,
       CASE WHEN price < 1000 THEN 'budget'
            WHEN price < 3000 THEN 'mid'
            ELSE 'premium' END AS tier
FROM products
ORDER BY price;

-- CASE inside an aggregate: pivot-style counts in a single pass
SELECT COUNT(*) AS total,
       SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS delivered,
       SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM orders;

-- Text functions
SELECT name, UPPER(name) AS upper_name, LENGTH(name) AS len, SUBSTR(name, 1, 5) AS first5,
       REPLACE(name, ' ', '_') AS slug
FROM products LIMIT 5;
SELECT email, SUBSTR(email, INSTR(email, '@') + 1) AS domain FROM customers LIMIT 3;

-- Date functions (SQLite stores dates as text 'YYYY-MM-DD')
SELECT order_date,
       strftime('%Y', order_date) AS year,
       strftime('%m', order_date) AS month,
       date(order_date, '+7 days') AS due_date,
       CAST(julianday('2026-01-01') - julianday(order_date) AS INTEGER) AS days_ago
FROM orders LIMIT 5;

-- Number functions
SELECT ROUND(2.567, 1) AS r, ABS(-4) AS a, MAX(3, 9, 5) AS biggest_of_row;
