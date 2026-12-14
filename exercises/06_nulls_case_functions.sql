-- Exercises 6: NULLs, CASE and functions
-- Write your query under each question, then run:  python check.py 06
-- Leave a question empty to skip it (it shows as TODO).
-- Database tables: departments, employees, customers, products, orders, order_items (see data/schema.sql)

-- Q1: Names of customers with no city recorded.
-- Hint: IS NULL, not = NULL



-- Q2: Customer name and city, showing 'Unknown' where the city is missing.
-- Hint: COALESCE



-- Q3: Label each product: 'budget' under 1000, 'mid' from 1000 up to 2999, 'premium' from 3000. Return name and tier.
-- Hint: CASE WHEN ... THEN ... END



-- Q4: Number of orders per year. Return year (text) and orders.
-- Hint: strftime('%Y', order_date)



-- Q5: Product names longer than 15 characters, with their length.
-- Hint: LENGTH(name)
