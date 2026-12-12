-- Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

-- Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    city VARCHAR(50) DEFAULT 'Kolkata',
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert course records
INSERT INTO Courses VALUES
(101, 'Java'),
(102, 'SQL'),
(103, 'Python');

-- Insert student records
INSERT INTO Students VALUES
(1, 'Aditya', 'aditya@example.com', 21, 'Patna', 101),
(2, 'Rahul', 'rahul@example.com', 22, 'Kolkata', 102);

-- Display students with their courses
SELECT s.student_name, c.course_name
FROM Students s
INNER JOIN Courses c
ON s.course_id = c.course_id;
