-- Solutions for Exercises 7: Self joins and set operations
-- Try the exercise first! Peeking defeats the point.

-- Q1: Each employee with their manager's name (NULL for the CEO). Return employee and manager.
SELECT e.name AS employee, m.name AS manager FROM employees e LEFT JOIN employees m ON m.emp_id = e.manager_id;

-- Q2: Every manager's name with their number of direct reports.
SELECT m.name AS manager, COUNT(*) AS reports FROM employees e JOIN employees m ON m.emp_id = e.manager_id GROUP BY m.emp_id, m.name;

-- Q3: Cities where customers live but no department has an office. Ignore customers with no city.
SELECT city FROM customers WHERE city IS NOT NULL EXCEPT SELECT location FROM departments;

-- Q4: One list of every distinct place across customer cities and department locations (ignore NULL).
SELECT city FROM customers WHERE city IS NOT NULL UNION SELECT location FROM departments;
