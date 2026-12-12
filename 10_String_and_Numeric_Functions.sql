-- Convert employee names to uppercase
SELECT UPPER(emp_name) AS upper_name
FROM Employees;

-- Convert employee names to lowercase
SELECT LOWER(emp_name) AS lower_name
FROM Employees;

-- Find length of employee names
SELECT emp_name, CHAR_LENGTH(emp_name) AS name_length
FROM Employees;

-- Extract first three characters
SELECT emp_name, SUBSTRING(emp_name, 1, 3) AS short_name
FROM Employees;

-- Combine name and department
SELECT CONCAT(emp_name, ' - ', department) AS details
FROM Employees;

-- Round salary
SELECT emp_name, ROUND(salary, 0) AS rounded_salary
FROM Employees;

-- Calculate salary after 10% increment
SELECT emp_name, salary, salary * 1.10 AS new_salary
FROM Employees;

-- Replace department name
SELECT emp_name, REPLACE(department, 'IT', 'Technology')
FROM Employees;
