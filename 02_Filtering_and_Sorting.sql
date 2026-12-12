-- Display employees from IT department
SELECT * FROM Employees
WHERE department = 'IT';

-- Employees earning more than 40000
SELECT * FROM Employees
WHERE salary > 40000;

-- AND operator
SELECT * FROM Employees
WHERE department = 'IT' AND salary > 45000;

-- OR operator
SELECT * FROM Employees
WHERE department = 'IT' OR department = 'HR';

-- BETWEEN operator
SELECT * FROM Employees
WHERE salary BETWEEN 35000 AND 50000;

-- IN operator
SELECT * FROM Employees
WHERE department IN ('IT', 'Finance');

-- LIKE operator
SELECT * FROM Employees
WHERE emp_name LIKE 'A%';

-- Sort salary in descending order
SELECT * FROM Employees
ORDER BY salary DESC;

-- Display unique departments
SELECT DISTINCT department FROM Employees;
