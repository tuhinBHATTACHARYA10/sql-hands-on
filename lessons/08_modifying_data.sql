-- LESSON 8: INSERT, UPDATE, DELETE, transactions
-- Safe to run: run_sql.py works on a throwaway copy of the database unless you pass --write.

-- INSERT: name your columns so the statement survives schema changes
INSERT INTO products (name, category, price, stock)
VALUES ('Laptop Stand', 'Accessories', 1299.0, 40);

-- Insert several rows at once
INSERT INTO products (name, category, price, stock)
VALUES ('Mouse Pad', 'Accessories', 349.0, 100),
       ('Cable Organizer', 'Accessories', 249.0, 75);

SELECT product_id, name, price FROM products ORDER BY product_id DESC LIMIT 4;

-- UPDATE: ALWAYS check the WHERE clause. Without it, every row changes.
-- Preview first with a SELECT, then run the UPDATE:
SELECT name, price FROM products WHERE category = 'Books';
UPDATE products SET price = ROUND(price * 1.10, 2) WHERE category = 'Books';
SELECT name, price FROM products WHERE category = 'Books';

-- DELETE: same rule. Preview, then delete.
SELECT * FROM products WHERE stock = 0;
DELETE FROM products WHERE stock = 0 AND product_id NOT IN (SELECT product_id FROM order_items);

-- Constraints protect your data. This fails because customer 9999 doesn't exist:
INSERT INTO orders (customer_id, order_date, status) VALUES (9999, '2026-01-01', 'placed');
-- This fails the CHECK constraint on status:
INSERT INTO orders (customer_id, order_date, status) VALUES (1, '2026-01-01', 'lost');

-- Transactions: group changes so they all happen, or none do
BEGIN;
UPDATE products SET stock = stock - 1 WHERE product_id = 1;
UPDATE products SET stock = stock - 1 WHERE product_id = 2;
SELECT product_id, stock FROM products WHERE product_id IN (1, 2);
ROLLBACK;     -- change your mind: everything since BEGIN is undone (COMMIT would keep it)
SELECT product_id, stock FROM products WHERE product_id IN (1, 2);

-- Upsert: insert, or update if the unique key already exists
INSERT INTO customers (name, email, city, signup_date)
VALUES ('Test User', 'test.user@example.com', 'Kolkata', '2026-01-01')
ON CONFLICT(email) DO UPDATE SET city = excluded.city;
