-- Restaurant Order Management System

CREATE DATABASE restaurant_db;
USE restaurant_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100),
    price DECIMAL(6,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

INSERT INTO customers (customer_name, phone)
VALUES ("Ravi Kumar", "9876543210"),
       ("Priya Sharma", "9123456780");

INSERT INTO menu_items (item_name, price)
VALUES ("Masala Dosa", 60),
       ("Veg Biryani", 120),
       ("Idli Sambar", 40),
       ("Paneer Curry", 150);

INSERT INTO orders (customer_id, order_date)
VALUES (1, "2025-01-21"),
       (2, "2025-01-22");

INSERT INTO order_details (order_id, item_id, quantity)
VALUES (1, 2, 1),
       (1, 4, 1),
       (2, 1, 2);

SELECT o.order_id, c.customer_name,
       SUM(m.price * d.quantity) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_details d ON o.order_id = d.order_id
JOIN menu_items m ON d.item_id = m.item_id
GROUP BY o.order_id;

SELECT m.item_name, COUNT(*) AS times_ordered
FROM order_details d
JOIN menu_items m ON d.item_id = m.item_id
GROUP BY m.item_name
ORDER BY times_ordered DESC;

SELECT o.order_id, c.customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;
