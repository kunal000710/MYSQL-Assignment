---------------------------------------------------
-- LAB SESSION 1 QUESTIOIN DAY 1 
---------------------------------------------------
create database StudentRepo;
-- Select the database named StudentRepo
USE StudentRepo;

select * from Students; 
-- Create a table named Students
CREATE TABLE Students (
    ID INT PRIMARY KEY NOT NULL,
    STUDENTNAME VARCHAR(255) NOT NULL,
    CLASS VARCHAR(255) NOT NULL,
    MARK INT NOT NULL,
    GENDER VARCHAR(255) NOT NULL
);

-- Insert multiple records into Students table
INSERT INTO Students (ID, STUDENTNAME, CLASS, MARK, GENDER) VALUES
(1, 'John Deo', 'Four', 75, 'female'),
(2, 'Max Ruin', 'Three', 85, 'male'),
(3, 'Arnold', 'Three', 55, 'male'),
(4, 'Krish Star', 'Four', 60, 'female'),
(5, 'John Mike', 'Four', 60, 'female'),
(6, 'Alex John', 'Four', 55, 'male'),
(7, 'My John Rob', 'Five', 78, 'male'),
(8, 'Asruid', 'Five', 85, 'male'),
(9, 'Tes Qry', 'Six', 78, 'male'),
(10, 'Big John', 'Four', 55, 'female');

SELECT * FROM Students;
-- Update marks of student with ID = 3
UPDATE Students
SET MARK = 70
WHERE ID = 3;
-- Delete the student record whose ID is 9
DELETE FROM Students
WHERE ID = 9;
-- Display only female students
SELECT * FROM Students
WHERE GENDER = 'female';

SELECT * FROM Studentss;

-- Create another table named studentss
CREATE TABLE studentss (
    student_id INT PRIMARY KEY,
    name VARCHAR(255),
    department VARCHAR(255),
    age INT,
    marks INT
);

-- Insert one record into studentss
INSERT INTO studentss VALUES (1, 'Amit', 'IT', 20, 75);

-- Insert multiple record into studentss
INSERT INTO studentss VALUES
(22, 'Riya', 'ECE', 21, 68),
(31, 'Karan', 'MECH', 22, 55);


-- Insert record without marks (marks becomes NULL)
INSERT INTO studentss (student_id, name, department, age)
VALUES (4, 'Neha', 'CSE', 19);

-- Insert record without age and marks (both become NULL)
INSERT INTO studentss (student_id, name, department)
VALUES (5, 'Rohit', 'BIO');


-- Insert complete record
INSERT INTO studentss VALUES (416, 'Pooja', 'CSE', 21, 88);



-- Display students from CSE department
SELECT * FROM Studentss
WHERE department = 'CSE';
    
-- Display students whose marks are greater than 70
SELECT * FROM studentss
WHERE marks > 70;

-- Display students whose age is between 18 and 22
SELECT * FROM studentss
WHERE age BETWEEN 18 AND 22;

UPDATE studentss
SET marks = 80
WHERE student_id = 1;

update studentss
set marks = marks + 5
where 1;

SELECT * FROM Studentss;

UPDATE studentss
SET department = 'IT'
WHERE student_id = 2;
UPDATE studentss
SET marks = 0
WHERE marks IS NULL;

UPDATE studentss
SET age = age + 1
WHERE department = 'ECE';

DELETE FROM studentss
WHERE student_id = 3;

DELETE FROM studentss
WHERE marks < 40;

-- Delete students belonging to MECH department
DELETE FROM studentss
WHERE department = 'MECH';
	