-- LESSON 7: Self joins and set operations

-- A self join joins a table to itself using two aliases.
-- Each employee next to their manager (the CEO has none, hence LEFT JOIN):
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON m.emp_id = e.manager_id
ORDER BY e.emp_id
LIMIT 12;

-- Count direct reports per manager
SELECT m.name AS manager, COUNT(*) AS direct_reports
FROM employees e
JOIN employees m ON m.emp_id = e.manager_id
GROUP BY m.emp_id, m.name
ORDER BY direct_reports DESC, manager;

-- Set operations stack the results of two queries (same number of columns):
--   UNION (distinct), UNION ALL (keep duplicates), INTERSECT (in both), EXCEPT (in first, not second)

-- Every city we know about, from customers or departments
SELECT city AS place FROM customers WHERE city IS NOT NULL
UNION
SELECT location FROM departments
ORDER BY place;

-- Cities with customers where we have no office
SELECT city FROM customers WHERE city IS NOT NULL
EXCEPT
SELECT location FROM departments;

-- Cities where we have both customers and an office
SELECT city FROM customers
INTERSECT
SELECT location FROM departments;
