-- LESSON 9: Designing tables, indexes, views

-- CREATE TABLE with the constraints you'll use constantly:
--   PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT, CHECK, FOREIGN KEY
CREATE TABLE reviews (
    review_id   INTEGER PRIMARY KEY,
    product_id  INTEGER NOT NULL REFERENCES products(product_id),
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    rating      INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment     TEXT,
    created_at  TEXT NOT NULL DEFAULT (date('now')),
    UNIQUE (product_id, customer_id)          -- one review per customer per product
);

INSERT INTO reviews (product_id, customer_id, rating, comment) VALUES (1, 1, 5, 'Great mouse');
INSERT INTO reviews (product_id, customer_id, rating) VALUES (1, 1, 4);   -- fails: UNIQUE
INSERT INTO reviews (product_id, customer_id, rating) VALUES (2, 1, 9);   -- fails: CHECK
SELECT * FROM reviews;

-- ALTER TABLE: add a column later
ALTER TABLE reviews ADD COLUMN helpful_votes INTEGER NOT NULL DEFAULT 0;

-- Indexes make lookups fast but slow down writes a little. Index columns you filter or join on.
-- EXPLAIN QUERY PLAN shows how SQLite will run a query. Look for SCAN (slow) vs SEARCH (fast):
EXPLAIN QUERY PLAN SELECT * FROM orders WHERE customer_id = 5;
CREATE INDEX idx_orders_customer ON orders(customer_id);
EXPLAIN QUERY PLAN SELECT * FROM orders WHERE customer_id = 5;

-- A view is a saved query you can treat like a table
CREATE VIEW order_totals AS
SELECT o.order_id, o.customer_id, o.order_date, o.status,
       SUM(oi.quantity * oi.unit_price) AS total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id;

SELECT * FROM order_totals ORDER BY total DESC LIMIT 5;

-- Normalisation in one sentence: store each fact once. That's why orders, order_items,
-- customers and products are separate tables instead of one giant spreadsheet.

-- DROP removes things (careful in real life!)
DROP VIEW order_totals;
DROP TABLE reviews;
