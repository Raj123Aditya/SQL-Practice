-- Employees earning above average salary
SELECT emp_name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees);

-- Employee with highest salary
SELECT emp_name, salary
FROM Employees
WHERE salary = (SELECT MAX(salary) FROM Employees);

-- Find second highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM Employees
WHERE salary < (SELECT MAX(salary) FROM Employees);

-- Employees working in Kolkata
SELECT emp_name, department
FROM Employees
WHERE department IN (
    SELECT dept_name
    FROM Departments
    WHERE location = 'Kolkata'
);

-- Employees earning above their department average
SELECT e.emp_name, e.salary
FROM Employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM Employees e2
    WHERE e2.department = e.department
);
