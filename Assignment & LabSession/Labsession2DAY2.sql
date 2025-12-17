-- CREATE DATABASE
CREATE DATABASE customerDB;

-- USE DATABASE
USE customerDB;

-- CREATE customers TABLE
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(15)
);

-- INSERT SAMPLE DATA
INSERT INTO customers VALUES
(1, 'Amit Kumar', 'amit@gmail.com', 'Mumbai', '9876543210'),
(2, 'Neha Sharma', 'neha@gmail.com', 'Delhi', '9876543211'),
(3, 'Ravi Patel', 'ravi@gmail.com', 'Mumbai', '9876543212'),
(4, 'Pooja Verma', 'pooja@gmail.com', 'Pune', '9876543213'),
(5, 'Karan Singh', 'karan@gmail.com', 'Delhi', '9876543214');

-- VIEW ALL DATA
SELECT * FROM customers;

-------------------------------------------------
-- LAB SESSION 2 REQUIRED QUERIES
-------------------------------------------------

-- 1. Retrieve all columns from customers table
SELECT * FROM customers;

-- 2. Retrieve customer name and email for customers in a specific city

SELECT customer_name, email
FROM customers
WHERE city = 'Mumbai';

