
USE Ecommerce_DB;

-- 1. INNER JOIN
-- Display customers who have placed orders

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;


-- 2. LEFT JOIN
-- Display all customers, including those
-- who have not placed any orders

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;


-- 3. RIGHT JOIN
-- Display all orders and their customers

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;


-- 4. MULTIPLE TABLE JOIN
-- Display customer names and products ordered

SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    p.price,
    (oi.quantity * p.price) AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;


-- 5. JOIN WITH GROUP BY
-- Calculate total spending by each customer

SELECT
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;


