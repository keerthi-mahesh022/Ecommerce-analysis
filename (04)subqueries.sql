
USE Ecommerce_DB;

-- 1. Products priced above the average product price
SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- 2. Customers who have placed orders
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

-- 3. Orders placed by customers from Bengaluru
SELECT order_id, customer_id, order_date, status
FROM orders
WHERE customer_id IN (
    SELECT customer_id
    FROM customers
    WHERE city = 'Bengaluru'
);

-- 4. Products with the highest price
SELECT product_name, price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);

-- 5. Customers whose total spending is above 10000
SELECT customer_name
FROM customers c
WHERE (
    SELECT SUM(oi.quantity * p.price)
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.customer_id = c.customer_id
) > 10000;
