
CREATE TABLE sales (
    sale_id INT,
    customer_id INT,
    product VARCHAR(30),
    category VARCHAR(30),
    sale_amount INT,
    sale_date DATE
);


INSERT INTO sales VALUES
(1, 101, 'Laptop', 'Electronics', 50000, '2024-01-10'),
(2, 101, 'Mouse', 'Electronics', 1500, '2024-01-15'),
(3, 102, 'Chair', 'Furniture', 7000, '2024-02-05'),
(4, 102, 'Table', 'Furniture', 12000, '2024-02-20'),
(5, 103, 'Phone', 'Electronics', 30000, '2024-01-25'),
(6, 104, 'Desk', 'Furniture', 10000, '2024-03-05'),
(7, 101, 'Keyboard', 'Electronics', 3000, '2024-03-10'),
(8, 105, 'Tablet', 'Electronics', 25000, '2024-02-15');

-- 1. Customers who made MORE THAN 2 purchases
SELECT customer_id
FROM sales
GROUP BY customer_id
HAVING COUNT(sale_id) > 2;

-- 2. Products with TOTAL sales amount greater than 30,000
SELECT product, SUM(sale_amount) AS total_sales
FROM sales
GROUP BY product
HAVING SUM(sale_amount) > 30000;

-- 3. Categories with MORE THAN 3 sales transactions
SELECT category, COUNT(*) AS total_transactions
FROM sales
GROUP BY category
HAVING COUNT(*) > 3;

-- 4. Customers whose AVERAGE purchase amount is greater than 20,000
SELECT customer_id, AVG(sale_amount) AS avg_purchase
FROM sales
GROUP BY customer_id
HAVING AVG(sale_amount) > 20000;

-- 5. Months having TOTAL sales greater than 50,000
SELECT MONTH(sale_date) AS sale_month,
       SUM(sale_amount) AS total_sales
FROM sales
GROUP BY MONTH(sale_date)
HAVING SUM(sale_amount) > 50000;

-- 6. Categories where MINIMUM sale amount is greater than 2,000
SELECT category, MIN(sale_amount) AS min_sale
FROM sales
GROUP BY category
HAVING MIN(sale_amount) > 2000;

-- 7. Customers whose TOTAL sales amount is BETWEEN 20,000 AND 80,000
SELECT customer_id, SUM(sale_amount) AS total_sales
FROM sales
GROUP BY customer_id
HAVING SUM(sale_amount) BETWEEN 20000 AND 80000;
