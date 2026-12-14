-- Exercises 7: Self joins and set operations
-- Write your query under each question, then run:  python check.py 07
-- Leave a question empty to skip it (it shows as TODO).
-- Database tables: departments, employees, customers, products, orders, order_items (see data/schema.sql)

-- Q1: Each employee with their manager's name (NULL for the CEO). Return employee and manager.
-- Hint: LEFT JOIN employees m ON m.emp_id = e.manager_id



-- Q2: Every manager's name with their number of direct reports.
-- Hint: join employees to itself and GROUP BY the manager



-- Q3: Cities where customers live but no department has an office. Ignore customers with no city.
-- Hint: EXCEPT



-- Q4: One list of every distinct place across customer cities and department locations (ignore NULL).
-- Hint: UNION removes duplicates
