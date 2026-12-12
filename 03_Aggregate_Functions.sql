-- Count total employees
SELECT COUNT(*) AS total_employees
FROM Employees;

-- Calculate total salary
SELECT SUM(salary) AS total_salary
FROM Employees;

-- Calculate average salary
SELECT AVG(salary) AS average_salary
FROM Employees;

-- Find highest salary
SELECT MAX(salary) AS highest_salary
FROM Employees;

-- Find lowest salary
SELECT MIN(salary) AS lowest_salary
FROM Employees;

-- Count unique departments
SELECT COUNT(DISTINCT department) AS total_departments
FROM Employees;
