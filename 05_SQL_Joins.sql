-- Create Departments table
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'IT', 'Kolkata'),
(2, 'HR', 'Delhi'),
(3, 'Finance', 'Mumbai'),
(4, 'Marketing', 'Bangalore');

-- INNER JOIN
SELECT e.emp_name, d.dept_name, d.location
FROM Employees e
INNER JOIN Departments d
ON e.department = d.dept_name;

-- LEFT JOIN
SELECT e.emp_name, d.dept_name
FROM Employees e
LEFT JOIN Departments d
ON e.department = d.dept_name;

-- RIGHT JOIN
SELECT e.emp_name, d.dept_name
FROM Employees e
RIGHT JOIN Departments d
ON e.department = d.dept_name;

-- FULL OUTER JOIN
SELECT e.emp_name, d.dept_name
FROM Employees e
FULL OUTER JOIN Departments d
ON e.department = d.dept_name;

-- CROSS JOIN
SELECT e.emp_name, d.dept_name
FROM Employees e
CROSS JOIN Departments d;
