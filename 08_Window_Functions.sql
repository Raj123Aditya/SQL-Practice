-- Assign row numbers based on salary
SELECT emp_name, salary,
ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM Employees;

-- Rank employees by salary
SELECT emp_name, salary,
RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM Employees;

-- Dense rank employees
SELECT emp_name, salary,
DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rank
FROM Employees;

-- Rank employees within each department
SELECT emp_name, department, salary,
RANK() OVER (
    PARTITION BY department ORDER BY salary DESC
) AS dept_rank
FROM Employees;

-- Calculate running total of salaries
SELECT emp_name, salary,
SUM(salary) OVER (ORDER BY emp_id) AS running_total
FROM Employees;

-- Display previous employee salary
SELECT emp_name, salary,
LAG(salary) OVER (ORDER BY emp_id) AS previous_salary
FROM Employees;
