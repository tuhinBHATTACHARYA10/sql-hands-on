-- Solutions for Exercises 1: SELECT basics
-- Try the exercise first! Peeking defeats the point.

-- Q1: List the name and price of every product in the 'Electronics' category.
SELECT name, price FROM products WHERE category = 'Electronics';

-- Q2: Show the 5 most expensive products (name, price), highest price first.
SELECT name, price FROM products ORDER BY price DESC LIMIT 5;

-- Q3: Find customers from Kolkata or Mumbai whose name starts with 'A'. Return name and city.
SELECT name, city FROM customers WHERE city IN ('Kolkata', 'Mumbai') AND name LIKE 'A%';

-- Q4: List the distinct order statuses.
SELECT DISTINCT status FROM orders;

-- Q5: List products priced between 500 and 1500 inclusive (name, price), cheapest first, ties broken by name.
SELECT name, price FROM products WHERE price BETWEEN 500 AND 1500 ORDER BY price, name;
