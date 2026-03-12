-- Create ecommerce database
CREATE DATABASE ecommerce;

-- Select the database
USE ecommerce;

-- Create Customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    address VARCHAR(255)
);

-- Create Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    description TEXT
);

-- Create Orders table with foreign key
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Insert sample customers
INSERT INTO customers (name,email,address) VALUES
('Rahul','rahul@mail.com','Delhi'),
('Anita','anita@mail.com','Mumbai'),
('Vikas','vikas@mail.com','Bangalore');

-- Insert sample products
INSERT INTO products (name,price,description) VALUES
('Product A',30,'Basic product'),
('Product B',60,'Medium product'),
('Product C',40,'Premium product');

-- Insert sample orders with foreign key(customer)
INSERT INTO orders (customer_id,order_date,total_amount) VALUES
(1,'2026-03-01',100),
(2,'2026-03-05',200),
(1,'2026-02-01',80);

-- Show all customers
SELECT * FROM customers;

-- Get customers who placed orders in last 30 days
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- Get total amount of orders placed by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.name;

-- Update price of Product C to 45
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- Add discount column to products table
ALTER TABLE products
ADD discount DECIMAL(5,2);

-- Get top 3 products with highest price
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- Get customer name and order date
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Retrieve orders with total greater than 150
SELECT *
FROM orders
WHERE total_amount > 150;

-- Create order_items table for normalization
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Get average of all order totals
SELECT AVG(total_amount) AS average_order_value
FROM orders;

-- Get customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';