-- Create table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Insert records
INSERT INTO Employees VALUES
(1, 'Amit', 'IT', 45000),
(2, 'Rahul', 'HR', 35000),
(3, 'Priya', 'Finance', 50000),
(4, 'Neha', 'IT', 55000),
(5, 'Rohan', 'Sales', 40000);

-- Read records
SELECT * FROM Employees;

-- Update record
UPDATE Employees
SET salary = 48000
WHERE emp_id = 1;

-- Delete record
DELETE FROM Employees
WHERE emp_id = 5;

-- Display updated records
SELECT * FROM Employees;
