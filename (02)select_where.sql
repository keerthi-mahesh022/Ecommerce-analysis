
USE Ecommerce_DB;

-- 1. SELECT: Display all customers
SELECT * FROM customers;

-- 2. SELECT: Display specific columns
SELECT customer_name, city
FROM customers;

-- 3. WHERE: Find customers from Bengaluru
SELECT *
FROM customers
WHERE city = 'Bengaluru';

-- 4. WHERE: Find products above 5000
SELECT *
FROM products
WHERE price > 5000;

-- 5. ORDER BY: Sort products by price
SELECT *
FROM products
ORDER BY price DESC;

-- 6. ORDER BY: Sort customers alphabetically
SELECT *
FROM customers
ORDER BY customer_name ASC;

-- 7. GROUP BY: Count customers in each city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

-- 8. GROUP BY: Count orders by status
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 9. GROUP BY: Calculate average product price
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

-- 10. WHERE + ORDER BY
SELECT *
FROM orders
WHERE status = 'Delivered'
ORDER BY order_date DESC;

