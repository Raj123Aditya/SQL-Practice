-- Employees earning above average salary
WITH AvgSalary AS (
    SELECT AVG(salary) AS avg_salary
    FROM Employees
)
SELECT emp_name, salary
FROM Employees
WHERE salary > (SELECT avg_salary FROM AvgSalary);

-- Department-wise salary analysis
WITH DeptSalary AS (
    SELECT department, AVG(salary) AS avg_salary
    FROM Employees
    GROUP BY department
)
SELECT * FROM DeptSalary
WHERE avg_salary > 40000;

-- Find top 3 highest-paid employees
WITH RankedEmployees AS (
    SELECT emp_name, salary,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM Employees
)
SELECT * FROM RankedEmployees
WHERE rnk <= 3;
