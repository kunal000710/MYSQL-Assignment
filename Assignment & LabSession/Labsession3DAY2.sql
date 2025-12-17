
CREATE DATABASE orderDB;
USE orderDB;

-- CREATE orders TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_amount INT,
    order_date DATE
) 

-- TURN OFF AUTOCOMMIT
SET autocommit = 0;

-------------------------------------------------
-- LAB SESSION 3 : TRANSACTION WITH SAVEPOINTS
-------------------------------------------------

-- BEGIN TRANSACTION
START TRANSACTION;

-- FIRST INSERT
INSERT INTO orders VALUES (1, 'Amit', 5000, '2025-01-10');
SAVEPOINT sp1;

-- SECOND INSERT
INSERT INTO orders VALUES (2, 'Neha', 7000, '2025-01-11');
SAVEPOINT sp2;

-- THIRD INSERT
INSERT INTO orders VALUES (3, 'Ravi', 9000, '2025-01-12');
SAVEPOINT sp3;

-- ROLLBACK TO SECOND SAVEPOINT
ROLLBACK TO sp2;

-- COMMIT THE TRANSACTION
COMMIT;


-- VIEW FINAL DATA

SELECT * FROM orders;
