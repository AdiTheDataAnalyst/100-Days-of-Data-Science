
-- =====================================================
-- DAY 06 - 100 DAYS OF DATA SCIENCE
-- Topic: SQL for Data Analytics
-- Database: Sales Database
-- Tool: MySQL Workbench
-- =====================================================


-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS sales_db;

USE sales_db;


-- 2. CREATE TABLES
-- These DROP statements reset only our practice tables.

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;


-- CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    age INT
);


-- PRODUCTS TABLE
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);


-- ORDERS TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 3. INSERT CUSTOMER DATA
INSERT INTO customers VALUES
(1, 'Amit', 'Nagpur', 25),
(2, 'Rahul', 'Pune', 28),
(3, 'Priya', 'Mumbai', 24),
(4, 'Sneha', 'Nagpur', 30),
(5, 'Vikas', 'Pune', 27),
(6, 'Neha', 'Mumbai', 26),
(7, 'Rohit', 'Delhi', 32),
(8, 'Pooja', 'Nagpur', 29);


-- 4. INSERT PRODUCT DATA
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Keyboard', 'Accessories', 1500),
(105, 'Monitor', 'Electronics', 12000),
(106, 'Mouse', 'Accessories', 800),
(107, 'Tablet', 'Electronics', 30000),
(108, 'Smart Watch', 'Accessories', 5000);


-- 5. INSERT ORDER DATA
INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-01-05'),
(1002, 2, 102, 2, '2026-01-07'),
(1003, 3, 103, 3, '2026-01-10'),
(1004, 4, 104, 2, '2026-01-12'),
(1005, 5, 105, 1, '2026-01-15'),
(1006, 6, 106, 4, '2026-01-18'),
(1007, 1, 102, 1, '2026-01-20'),
(1008, 7, 107, 1, '2026-01-22'),
(1009, 8, 108, 2, '2026-01-25'),
(1010, 2, 103, 2, '2026-01-27'),
(1011, 3, 101, 1, '2026-02-02'),
(1012, 5, 106, 3, '2026-02-05');


-- =====================================================
-- 6. BASIC SELECT QUERIES
-- =====================================================

-- Display all customers
SELECT * FROM customers;

-- Display all products
SELECT * FROM products;

-- Display all orders
SELECT * FROM orders;

-- Select specific columns
SELECT customer_name, city
FROM customers;


-- =====================================================
-- 7. WHERE CONDITION
-- =====================================================

-- Customers from Nagpur
SELECT *
FROM customers
WHERE city = 'Nagpur';

-- Customers older than 25
SELECT *
FROM customers
WHERE age > 25;

-- Products costing more than 5000
SELECT *
FROM products
WHERE price > 5000;

-- Multiple conditions
SELECT *
FROM customers
WHERE city = 'Nagpur' AND age > 25;


-- =====================================================
-- 8. ORDER BY
-- =====================================================

-- Products sorted by price (highest first)
SELECT *
FROM products
ORDER BY price DESC;

-- Customers sorted by age (lowest first)
SELECT *
FROM customers
ORDER BY age ASC;


-- =====================================================
-- 9. LIMIT
-- =====================================================

-- Top 5 expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;


-- =====================================================
-- 10. AGGREGATE FUNCTIONS
-- =====================================================

-- Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Average product price
SELECT AVG(price) AS average_price
FROM products;

-- Highest product price
SELECT MAX(price) AS highest_price
FROM products;

-- Lowest product price
SELECT MIN(price) AS lowest_price
FROM products;

-- Total product price
SELECT SUM(price) AS total_product_price
FROM products;


-- =====================================================
-- 11. GROUP BY
-- =====================================================

-- Number of customers in each city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

-- Number of products in each category
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- Average price of each category
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;


-- =====================================================
-- 12. HAVING
-- =====================================================

-- Cities having more than 2 customers
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;

-- Product categories with average price above 5000
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 5000;


-- =====================================================
-- 13. INNER JOIN
-- =====================================================

-- Display orders with customer names
SELECT
    orders.order_id,
    customers.customer_name,
    orders.product_id,
    orders.quantity,
    orders.order_date
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id;


-- =====================================================
-- 14. MULTIPLE TABLE JOIN
-- =====================================================

-- Display complete sales details
SELECT
    o.order_id,
    c.customer_name,
    c.city,
    p.product_name,
    p.category,
    p.price,
    o.quantity,
    (p.price * o.quantity) AS total_amount,
    o.order_date
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN products p
ON o.product_id = p.product_id;


-- =====================================================
-- 15. LEFT JOIN
-- =====================================================

-- Display all customers, including those without orders
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;


-- =====================================================
-- 16. BUSINESS SALES ANALYSIS
-- =====================================================

-- Total revenue
SELECT
    SUM(p.price * o.quantity) AS total_revenue
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id;


-- Revenue generated by each customer
SELECT
    c.customer_name,
    SUM(p.price * o.quantity) AS total_spent
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;


-- Revenue generated by each product
SELECT
    p.product_name,
    SUM(p.price * o.quantity) AS total_revenue
FROM products p
INNER JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;


-- Monthly sales analysis
SELECT
    MONTH(order_date) AS sales_month,
    SUM(p.price * o.quantity) AS monthly_revenue
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id
GROUP BY MONTH(order_date)
ORDER BY sales_month;


-- =====================================================
-- 17. SUBQUERY
-- =====================================================

-- Products costing more than average product price
SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- Customers who have placed at least one order
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);


-- =====================================================
-- 18. CASE STATEMENT
-- =====================================================

-- Categorize products based on price
SELECT
    product_name,
    price,
    CASE
        WHEN price >= 30000 THEN 'Expensive'
        WHEN price >= 5000 THEN 'Medium'
        ELSE 'Affordable'
    END AS price_category
FROM products;


-- =====================================================
-- 19. DATE FILTERING
-- =====================================================

-- Orders placed in January 2026
SELECT *
FROM orders
WHERE order_date >= '2026-01-01'
AND order_date < '2026-02-01';


-- =====================================================
-- 20. FINAL BUSINESS QUESTIONS
-- =====================================================

-- Q1. Which customer spent the most?
SELECT
    c.customer_name,
    SUM(p.price * o.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 1;


-- Q2. Which product generated the highest revenue?
SELECT
    p.product_name,
    SUM(p.price * o.quantity) AS revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 1;


-- Q3. How many orders were placed?
SELECT COUNT(*) AS total_orders
FROM orders;


-- Q4. Which city has the most customers?
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC
LIMIT 1;


-- Q5. What is the total quantity of products sold?
SELECT SUM(quantity) AS total_quantity_sold
FROM orders;


-- =====================================================
-- DAY 06 COMPLETED
-- =====================================================

SELECT 'Day 06 - SQL Practice Completed!' AS message;

