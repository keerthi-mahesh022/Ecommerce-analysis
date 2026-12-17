USE Ecommerce_DB;

-- 1. Count the total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;


-- 2. Calculate the total revenue generated from all orders
SELECT SUM(oi.quantity * p.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;


-- 3. Find the average price of all products
SELECT AVG(price) AS average_product_price
FROM products;


-- 4. Find the cheapest product
SELECT product_name, price
FROM products
WHERE price = (
    SELECT MIN(price)
    FROM products
);


-- 5. Find the most expensive product
SELECT product_name, price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);


-- 6. Calculate the total spending of each customer
SELECT c.customer_id,
       c.customer_name,
       SUM(oi.quantity * p.price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;