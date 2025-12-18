
CREATE DATABASE CustomerOrderDB;
USE CustomerOrderDB;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    status VARCHAR(20)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    customer_id INT,
    payment_date DATE,
    amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, 'Amit', 'Delhi', 'Active'),
(2, 'Bala', 'Chennai', 'Active'),
(3, 'Charan', 'Mumbai', 'Inactive'),
(4, 'Deepa', 'Delhi', 'Active'),
(5, 'Esha', 'Mumbai', 'Active');

INSERT INTO orders VALUES
(101, 1, '2024-01-05', 5000),
(102, 1, '2024-02-10', 7000),
(103, 2, '2024-01-15', 3000),
(104, 2, '2024-03-20', 8000),
(105, 4, '2024-02-25', 6000);

INSERT INTO payments VALUES
(201, 1, '2024-01-07', 5000),
(202, 1, '2024-02-12', 4000),
(203, 2, '2024-01-17', 3000),
(204, 4, '2024-03-01', 6000);

-- 1. Customers who placed MORE orders than the average orders per customer
SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >
       (
           SELECT AVG(order_count)
           FROM (
               SELECT COUNT(order_id) AS order_count
               FROM orders
               GROUP BY customer_id
           ) AS avg_orders
       );

-- 2. Customers whose TOTAL order amount is greater than
--    the AVERAGE order amount of all customers
SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.order_amount) >
       (SELECT AVG(order_amount) FROM orders);

-- 3. Customers living in cities where at least one INACTIVE customer exists
SELECT customer_id, customer_name, city
FROM customers
WHERE city IN
      (SELECT city FROM customers WHERE status = 'Inactive');

-- 4. Customers who have NEVER made any payment
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN payments p ON c.customer_id = p.customer_id
WHERE p.customer_id IS NULL;

-- 5. Customers whose TOTAL payments are LESS than their TOTAL order amount
SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN payments p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING IFNULL(SUM(p.amount), 0) < SUM(o.order_amount);

-- 6. Customers who made MORE payments than orders
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN payments p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.payment_id) > COUNT(o.order_id);

-- 7. Customers who have ONLY ONE order
SELECT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) = 1;

-- 8. Customers whose order amount is HIGHER than at least
--    one order placed by another customer in the SAME city
SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_amount >
      ANY (
          SELECT o2.order_amount
          FROM orders o2
          JOIN customers c2 ON o2.customer_id = c2.customer_id
          WHERE c.city = c2.city
            AND c.customer_id <> c2.customer_id
      );
      
-- 9. Customers who have NOT placed any orders but HAVE made payments
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON c.customer_id = p.customer_id
WHERE o.order_id IS NULL;
