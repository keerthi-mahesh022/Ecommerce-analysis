
-- 1. CREATE SALES ANALYSIS VIEW

CREATE OR REPLACE VIEW sales_analysis AS
SELECT
    o.order_id,
    c.customer_name,
    c.city,
    o.order_date,
    o.status,
    p.product_name,
    p.category,
    p.price,
    oi.quantity,
    (p.price * oi.quantity) AS total_sales
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id;


-- 2. CREATE CUSTOMER ORDERS VIEW

CREATE OR REPLACE VIEW customer_orders AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 3. CREATE INDEXES

CREATE INDEX idx_orders_order_date
ON orders(order_date);

CREATE INDEX idx_order_items_quantity
ON order_items(quantity);


-- 4. DISPLAY SALES ANALYSIS VIEW

SELECT * FROM sales_analysis;


-- 5. DISPLAY CUSTOMER ORDERS VIEW

SELECT * FROM customer_orders;


-- 6. VERIFY INDEXES

SHOW INDEX FROM orders;

SHOW INDEX FROM order_items;
