
DROP DATABASE IF EXISTS StudentDB;
CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30)
);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50)
);

CREATE TABLE Marks (
    student_id INT,
    subject_id INT,
    marks INT,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Students VALUES
(1, 'Naveen', 'CSE'),
(2, 'Rahul', 'ECE'),
(3, 'Priya', 'CSE');

INSERT INTO Subjects VALUES
(101, 'DBMS'),
(102, 'SQL'),
(103, 'Java');

INSERT INTO Marks VALUES
(1, 101, 90),
(1, 102, 85),
(1, 103, 80),
(2, 101, 75),
(2, 102, 80),
(2, 103, 70),
(3, 101, 95),
(3, 102, 92),
(3, 103, 88);
SELECT s.name, sub.subject_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id;
SELECT MAX(marks) AS highest_marks
FROM Marks;
SELECT s.name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.marks > 80;
SELECT s.name, AVG(m.marks) AS average_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.name;