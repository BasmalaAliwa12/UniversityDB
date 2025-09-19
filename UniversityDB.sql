CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName VARCHAR(100) NOT NULL,
    Building VARCHAR(50)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M', 'F')),
    DateOfBirth DATE,
    DepartmentID INT,
    CONSTRAINT FK_Student_Department FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

CREATE TABLE Professors (
    ProfessorID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Title VARCHAR(50), 
    DepartmentID INT,
    CONSTRAINT FK_Professor_Department FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY IDENTITY(1,1),
    CourseName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0),
    DepartmentID INT,
    ProfessorID INT,
    CONSTRAINT FK_Course_Department FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID),
    CONSTRAINT FK_Course_Professor FOREIGN KEY (ProfessorID)
        REFERENCES Professors(ProfessorID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT,
    CourseID INT,
    Grade CHAR(2), -- A, B, C, D, F
    Semester VARCHAR(20),
    Year INT,
    CONSTRAINT FK_Enrollment_Student FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),
    CONSTRAINT FK_Enrollment_Course FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID)
);


INSERT INTO Departments (DepartmentName, Building)
VALUES
('Computer Science', 'Building A'),
('Information Systems', 'Building B'),
('Mathematics', 'Building C'),
('Business Administration', 'Building D');

INSERT INTO Students (FirstName, LastName, Gender, DateOfBirth, DepartmentID)
VALUES
('Omar', 'Hassan', 'M', '2002-03-15', 1),
('Mona', 'Ali', 'F', '2001-11-20', 2),
('Youssef', 'Khaled', 'M', '2000-06-05', 1),
('Sara', 'Mahmoud', 'F', '2002-01-25', 3),
('Ahmed', 'Mostafa', 'M', '2001-09-10', 4),
('Nour', 'Samir', 'F', '2003-07-18', 2),
('Hany', 'Fouad', 'M', '2002-02-28', 3),
('Salma', 'Reda', 'F', '2002-12-10', 1),
('Karim', 'Hossam', 'M', '2001-08-19', 2),
('Nada', 'Ehab', 'F', '2000-04-23', 3),
('Tamer', 'Farouk', 'M', '2003-03-05', 4),
('Hoda', 'Mohsen', 'F', '2002-06-14', 1),
('Mahmoud', 'Gamal', 'M', '2001-09-30', 2),
('Dina', 'Ashraf', 'F', '2000-11-22', 3),
('Ali', 'Tawfik', 'M', '2002-02-01', 4),
('Rana', 'Wael', 'F', '2003-05-27', 1),
('Mostafa', 'Adham', 'M', '2001-07-16', 2),
('Yara', 'Ayman', 'F', '2002-09-12', 1),
('Hussein', 'Magdy', 'M', '2001-03-22', 2),
('Malak', 'Mostafa', 'F', '2000-12-02', 3),
('Fady', 'Nabil', 'M', '2003-01-18', 4),
('Aya', 'Khaled', 'F', '2002-10-09', 1),
('Mohamed', 'Reda', 'M', '2001-05-30', 2),
('Farida', 'Othman', 'F', '2000-07-14', 3),
('Adel', 'Sami', 'M', '2003-02-27', 4),
('Hanin', 'Lotfy', 'F', '2002-11-25', 1),
('Bassel', 'Hamdy', 'M', '2001-04-08', 2);

INSERT INTO Professors (FirstName, LastName, Title, DepartmentID)
VALUES
('Khaled', 'Ibrahim', 'Professor', 1),
('Laila', 'Omar', 'Associate Professor', 2),
('Hesham', 'Adel', 'Assistant Professor', 3),
('Samia', 'Hassan', 'Lecturer', 4),
('Amr', 'Saad', 'Professor', 1),
('Mervat', 'Lotfy', 'Associate Professor', 2),
('Hany', 'Selim', 'Lecturer', 3),
('Nadia', 'Kamal', 'Assistant Professor', 4),
('Sherif', 'Khalil', 'Professor', 1),
('Dalia', 'Fathi', 'Lecturer', 2),
('Mostafa', 'Shehata', 'Associate Professor', 3),
('Rasha', 'Gad', 'Assistant Professor', 4);

INSERT INTO Courses (CourseName, Credits, DepartmentID, ProfessorID)
VALUES
('Database Systems', 3, 1, 1),
('Operating Systems', 4, 1, 1),
('Data Analysis', 3, 2, 2),
('Statistics', 3, 3, 3),
('Accounting Principles', 2, 4, 4),
('Business Management', 3, 4, 4),
('Computer Networks', 3, 1, 5),
('Artificial Intelligence', 4, 1, 5),
('Information Security', 3, 2, 6),
('Linear Algebra', 3, 3, 7),
('Economics', 2, 4, 8),
('Marketing Management', 3, 4, 8),
('Machine Learning', 4, 1, 9),
('Cloud Computing', 3, 1, 9),
('Big Data Analytics', 4, 2, 10),
('Research Methods', 2, 3, 11),
('Financial Accounting', 3, 4, 12),
('Strategic Management', 3, 4, 12);

INSERT INTO Enrollments (StudentID, CourseID, Grade, Semester, Year)
VALUES
(1, 1, 'A', 'Fall', 2023),
(1, 2, 'B', 'Fall', 2023),
(2, 3, 'A', 'Fall', 2023),
(3, 1, 'C', 'Fall', 2023),
(3, 2, 'B', 'Spring', 2024),
(4, 4, 'A', 'Spring', 2024),
(5, 5, 'B', 'Fall', 2023),
(6, 3, 'A', 'Spring', 2024),
(7, 4, 'C', 'Fall', 2023),
(5, 6, 'A', 'Spring', 2024),
(2, 1, 'B', 'Spring', 2024),
(6, 2, 'A', 'Fall', 2023),
(8, 7, 'A', 'Fall', 2023),
(9, 8, 'B', 'Fall', 2023),
(10, 9, 'C', 'Fall', 2023),
(11, 10, 'B', 'Spring', 2024),
(12, 11, 'A', 'Spring', 2024),
(13, 12, 'A', 'Fall', 2023),
(14, 7, 'B', 'Spring', 2024),
(15, 8, 'C', 'Fall', 2023),
(16, 9, 'A', 'Spring', 2024),
(17, 10, 'B', 'Spring', 2024),
(18, 11, 'A', 'Fall', 2023),
(19, 12, 'C', 'Spring', 2024),
(20, 7, 'B', 'Fall', 2023),
(1, 8, 'A', 'Spring', 2024),
(2, 9, 'B', 'Fall', 2023),
(3, 10, 'C', 'Spring', 2024),
(21, 13, 'A', 'Fall', 2024),
(22, 14, 'B', 'Fall', 2024),
(23, 15, 'A', 'Fall', 2024),
(24, 16, 'B', 'Spring', 2025),
(25, 17, 'A', 'Spring', 2025),
(26, 18, 'C', 'Fall', 2024),
(27, 15, 'B', 'Spring', 2025),
(21, 11, 'A', 'Fall', 2024),
(22, 13, 'B', 'Spring', 2025),
(23, 14, 'C', 'Fall', 2024),
(24, 15, 'A', 'Spring', 2025),
(25, 16, 'B', 'Fall', 2024),
(26, 17, 'A', 'Spring', 2025),
(27, 18, 'C', 'Spring', 2025),
(20, 13, 'A', 'Fall', 2024),
(19, 8, 'B', 'Spring', 2025),
(18, 13, 'C', 'Fall', 2024),
(15, 14, 'B', 'Spring', 2025),
(12, 15, 'A', 'Fall', 2024),
(10, 16, 'B', 'Spring', 2025);


SELECT StudentID, FirstName, LastName, DateOfBirth
FROM Students
WHERE YEAR(DateOfBirth) > 2002
ORDER BY DateOfBirth;

SELECT StudentID, FirstName, LastName, DateOfBirth
FROM Students
ORDER BY DateOfBirth ASC;

SELECT StudentID, FirstName, LastName
FROM Students
WHERE DepartmentID IS NULL;

SELECT AVG(Credits) AS AvgCredits
FROM Courses;

SELECT CourseID, CourseName, Credits
FROM Courses
WHERE Credits > 3;

SELECT d.DepartmentName, COUNT(s.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Students s ON d.DepartmentID = s.DepartmentID
GROUP BY d.DepartmentName
ORDER BY TotalStudents DESC;

SELECT c.CourseName, AVG(
    CASE Grade 
        WHEN 'A' THEN 4
        WHEN 'B' THEN 3
        WHEN 'C' THEN 2
        WHEN 'D' THEN 1
        ELSE 0
    END
) AS AverageGPA
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseName
ORDER BY AverageGPA DESC;

SELECT s.StudentID, s.FirstName, s.LastName, COUNT(*) AS NumOfAs
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
WHERE e.Grade = 'A'
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(*) > 1
ORDER BY NumOfAs DESC;

SELECT p.FirstName + ' ' + p.LastName AS ProfessorName,
       COUNT(e.StudentID) AS TotalStudents
FROM Professors p
JOIN Courses c
ON p.ProfessorID = c.ProfessorID
JOIN Enrollments e 
ON c.CourseID = e.CourseID
GROUP BY p.FirstName, p.LastName
ORDER BY TotalStudents DESC;

SELECT s.StudentID, s.FirstName + ' ' + s.LastName AS StudentName, COUNT(e.CourseID) AS TotalCourses
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
GROUP BY s.StudentID, s.FirstName, s.LastName
ORDER BY TotalCourses DESC;