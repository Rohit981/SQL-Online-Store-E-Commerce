CREATE DATABASE IF NOT EXISTS commerce;
USE commerce;

CREATE TABLE catagories(
    category_ID INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE customers(
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products(
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >0),
    stock_quantity INT NOT NULL DEFAULT 0,
    FOREIGN KEY(category_id) REFERENCES catagories(category_ID)
);

CREATE TABLE orders(
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items(
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity>0),
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

------------------------ SAMPLE DATA------------------

INSERT INTO catagories(category_name) VALUES
    ('Electronics'), ('Books'), ('Clothing');


INSERT INTO customers(first_name, last_name, email,city) VALUES
    ('John','Smith','john@gmail.com','New York'),
    ('Robert', 'Paterson', 'Robert@gmail.com', 'London'),
    ('Henry', 'Cavil', 'Henry@gmail.com','California');

-- DELETE DUPLICATE CUSTOMERS FROM TABLE
DELETE FROM customers WHERE customer_id >=19;

INSERT INTO products(product_name,category_id,price, stock_quantity) VALUES
    ('Wireless Earbuds', 1, 1999.00,50),
    ('Python Crash Course', 2, 599.00,100),
    ('Cotton T-Shirt', 3, 499.00, 200),
    ('Phone Charger', 1, 799.00, 80);

INSERT INTO orders(customer_id, order_date, `status`) VALUES
    (1, '2026-11-01 10:30:00', 'delivered'),
    (2, '2026-11-03 14:15:00', 'delivered'),
    (3, '2026-11-10 09:00:00', 'shipped');

INSERT INTO order_items(order_id,product_id,quantity, unit_price) VALUES
    (1,1,1,1999.00),
    (1,2,2,599.00),
    (2,3,3,499.00),
    (3,4,1,799.00);







