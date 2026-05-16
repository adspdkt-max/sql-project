CREATE DATABASE StudentManagementSystem;
USE StudentManagementSystem;
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    department VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    faculty_name VARCHAR(100)
);
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    total_classes INT,
    attended_classes INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);
INSERT INTO Students(student_name, gender, department, phone, email)
VALUES
('Allwin', 'Male', 'CSE', '9876543210', 'allwin@gmail.com'),
('Rahul', 'Male', 'ECE', '9876501234', 'rahul@gmail.com'),
('Priya', 'Female', 'IT', '9876547890', 'priya@gmail.com');
INSERT INTO Courses(course_name, faculty_name)
VALUES
('Database Management System', 'Dr. Kumar'),
('Java Programming', 'Dr. Raj'),
('Python Programming', 'Dr. Meena');
INSERT INTO Marks(student_id, course_id, marks)
VALUES
(1, 1, 85),
(1, 2, 90),
(2, 1, 78),
(3, 3, 88);
INSERT INTO Attendance(student_id, total_classes, attended_classes)
VALUES
(1, 100, 92),
(2, 100, 80),
(3, 100, 95);
SELECT * FROM Students;
SELECT s.student_name, c.course_name, m.marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id;
SELECT s.student_name, AVG(m.marks) AS AverageMarks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.student_name;
SELECT
    s.student_name,
    (attended_classes * 100 / total_classes) AS AttendancePercentage
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id;
UPDATE Students
SET phone = '9999999999'
WHERE student_id = 1;
DELETE FROM Marks
WHERE mark_id = 2;