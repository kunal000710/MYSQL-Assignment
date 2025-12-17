-- CREATE DATABASE
CREATE DATABASE funcDB;

-- USE DATABASE
USE funcDB;

-- CREATE TABLE
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    join_date DATE,
    dept VARCHAR(20)
);

-- INSERT DATA
INSERT INTO employees VALUES
(1, 'Amit', 30000, '2021-05-10', 'HR'),
(2, 'Ravi', 50000, '2020-03-15', 'IT'),
(3, 'Neha', 70000, '2019-07-20', 'Finance'),
(4, 'Meena', 60000, '2022-01-12', 'IT');

-- VIEW TABLE
SELECT * FROM employees;

-------------------------------------------------
-- SCALAR FUNCTIONS
-------------------------------------------------

-- Display employee names in uppercase
SELECT UPPER(emp_name) AS emp_name_upper
FROM employees;

-- Show employee name and length of name
SELECT emp_name, LENGTH(emp_name) AS name_length
FROM employees;

-- Display current date
SELECT CURDATE();

-- Calculate years of experience using join date
SELECT emp_name,
       YEAR(CURDATE()) - YEAR(join_date) AS experience_years
FROM employees;

-------------------------------------------------
-- AGGREGATE FUNCTIONS
-------------------------------------------------

-- Count total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Find average salary
SELECT AVG(salary) AS average_salary
FROM employees;

-- Display department-wise total salary
SELECT dept, SUM(salary) AS total_salary
FROM employees
GROUP BY dept;

-- Find maximum salary in IT department
SELECT MAX(salary) AS max_salary_IT
FROM employees
WHERE dept = 'IT';

-------------------------------------------------
-- EXPRESSIONS & CASE
-------------------------------------------------

-- Display salary category using CASE
SELECT emp_name, salary,
CASE
    WHEN salary < 40000 THEN 'Low'
    WHEN salary BETWEEN 40000 AND 60000 THEN 'Medium'
    ELSE 'High'
END AS salary_category
FROM employees;

-- Show bonus amount using CASE
SELECT emp_name, salary,
CASE
    WHEN salary >= 60000 THEN salary * 0.10
    ELSE salary * 0.05
END AS bonus_amount
FROM employees;
