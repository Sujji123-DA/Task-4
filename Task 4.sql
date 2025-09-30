CREATE DATABASE ecommerce_db;

USE ecommerce_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    country VARCHAR(50)
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_name, email, country) VALUES
('Alice', 'alice@example.com', 'India'),
('Bob', 'bob@example.com', 'USA'),
('Charlie', 'charlie@example.com', 'UK');

INSERT INTO products (product_name, price) VALUES
('Widget', 25.50),
('Gizmo', 75.00),
('Mega', 150.00);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-09-01', 200.00),
(2, '2025-09-02', 80.00),
(1, '2025-09-03', 60.00),
(3, '2025-09-04', 300.00);

INSERT INTO order_details (order_id, product_id, quantity, price) VALUES
(1, 3, 1, 150.00),
(1, 2, 1, 50.00),
(2, 1, 2, 40.00),
(3, 1, 2, 50.00),
(4, 3, 2, 300.00);

SELECT order_id, customer_id, order_date, total_amount
FROM orders
WHERE total_amount > 100;

SELECT product_id, product_name, price
FROM products
ORDER BY price DESC;

SELECT customer_id, COUNT(order_id) AS total_orders, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

SELECT o.order_id, c.customer_name, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

SELECT p.product_name, od.quantity, o.order_date
FROM products p
LEFT JOIN order_details od ON p.product_id = od.product_id
LEFT JOIN orders o ON od.order_id = o.order_id;

SELECT customer_name, total_spent
FROM (
    SELECT c.customer_name, SUM(o.total_amount) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_name
) t
WHERE total_spent > 150;

DROP VIEW IF EXISTS Top_Customers;
CREATE VIEW Top_Customers AS
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

CREATE INDEX idx_orders_customer_id ON orders(customer_id);