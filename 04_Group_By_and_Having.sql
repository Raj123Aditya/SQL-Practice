-- Count employees in each department
SELECT department, COUNT(*) AS employee_count
FROM Employees
GROUP BY department;

-- Calculate average salary by department
SELECT department, AVG(salary) AS avg_salary
FROM Employees
GROUP BY department;

-- Calculate total salary by department
SELECT department, SUM(salary) AS total_salary
FROM Employees
GROUP BY department;

-- Departments having more than one employee
SELECT department, COUNT(*) AS employee_count
FROM Employees
GROUP BY department
HAVING COUNT(*) > 1;

-- Departments with average salary above 40000
SELECT department, AVG(salary) AS avg_salary
FROM Employees
GROUP BY department
HAVING AVG(salary) > 40000;
