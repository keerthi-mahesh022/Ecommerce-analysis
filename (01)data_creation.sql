DROP DATABASE ecommerce_db;
-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS Ecommerce_DB;

USE Ecommerce_DB;

-- 2. CREATE TABLES
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 3. INSERT DATA INTO TABLES
INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Bengaluru'),
(2, 'Priya Patel', 'priya@gmail.com', 'Mysuru'),
(3, 'Amit Kumar', 'amit@gmail.com', 'Chennai'),
(4, 'Sneha Reddy', 'sneha@gmail.com', 'Hyderabad'),
(5, 'Arjun Rao', 'arjun@gmail.com', 'Mumbai');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Keyboard', 'Accessories', 1500),
(105, 'Smart Watch', 'Electronics', 5000);

INSERT INTO orders VALUES
(1001, 1, '2026-01-05', 'Delivered'),
(1002, 2, '2026-01-08', 'Delivered'),
(1003, 3, '2026-01-10', 'Pending'),
(1004, 1, '2026-01-15', 'Delivered'),
(1005, 4, '2026-01-18', 'Shipped'),
(1006, 5, '2026-01-20', 'Delivered');

INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 104, 2),
(5, 1004, 105, 1),
(6, 1005, 101, 1),
(7, 1006, 103, 1);

-- 10. DISPLAY ALL TABLES
SHOW TABLES;

-- 11. DISPLAY TABLE DATA
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;




