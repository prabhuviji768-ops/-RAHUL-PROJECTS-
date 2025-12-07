--Amazon Project
--Database setup
CREATE DATABASE Amazon_sales;
USE Amazon_sales;

--Create tables like customers,order_items,products,orders,category,payments,sellers,inventory
--~shopping table

-- Customers Table
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    f_name VARCHAR(50),
    t_name VARCHAR(50),
    address VARCHAR(255)
);

-- Category Table
DROP TABLE IF EXISTS category;
CREATE TABLE category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- Products Table
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    cogs DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

-- Sellers Table
DROP TABLE if EXISTS sellers;
CREATE TABLE sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100)
);

-- Orders Table
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    order_status VARCHAR(50),
    product_id INT,
    sales_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (sales_id) REFERENCES sellers(seller_id)
);

-- Order Items Table
DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price_per_unit DECIMAL(10,2),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Payment Table
DROP TABLE IF EXISTS payment;
CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    payment_date DATE,
    payment_mode VARCHAR(50),
    payment_status VARCHAR(50),
    order_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Shopping Table
DROP TABLE IF EXISTS shopping;
CREATE TABLE shopping (
    shopping_id INT PRIMARY KEY,
    order_id INT,
    delivery_status VARCHAR(50),
    shopping_date DATE,
    return_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

--Insert all Query Values
-- 1. Customers (10 sample customers)
INSERT INTO customers (customer_id, f_name, t_name, address) VALUES
(1, 'John', 'Doe', '123 Main St, CityA'),
(2, 'Jane', 'Smith', '456 Oak St, CityB'),
(3, 'Alice', 'Johnson', '789 Pine St, CityC'),
(4, 'Bob', 'Brown', '101 Maple St, CityD'),
(5, 'Charlie', 'Davis', '202 Elm St, CityE'),
(6, 'Diana', 'Miller', '303 Cedar St, CityF'),
(7, 'Ethan', 'Wilson', '404 Birch St, CityG'),
(8, 'Fiona', 'Taylor', '505 Walnut St, CityH'),
(9, 'George', 'Anderson', '606 Ash St, CityI'),
(10, 'Hannah', 'Thomas', '707 Spruce St, CityJ');

-- 2. Category (5 sample categories)
INSERT INTO category (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Clothing'),
(4, 'Home & Kitchen'),
(5, 'Sports');

-- 3. Products (10 sample products)
INSERT INTO products (product_id, product_name, price, cogs, category_id) VALUES
(1, 'Smartphone', 500.00, 300.00, 1),
(2, 'Laptop', 1000.00, 700.00, 1),
(3, 'Novel', 20.00, 10.00, 2),
(4, 'T-Shirt', 15.00, 5.00, 3),
(5, 'Blender', 80.00, 50.00, 4),
(6, 'Basketball', 25.00, 15.00, 5),
(7, 'Headphones', 150.00, 90.00, 1),
(8, 'Cookbook', 30.00, 18.00, 2),
(9, 'Jeans', 40.00, 20.00, 3),
(10, 'Microwave', 120.00, 70.00, 4);

-- 4. Sellers (5 sample sellers)
INSERT INTO sellers (seller_id, seller_name) VALUES
(1, 'TechStore'),
(2, 'BookWorld'),
(3, 'ClothHub'),
(4, 'HomeEssentials'),
(5, 'SportsArena');

-- 5. Orders (10 sample orders)
INSERT INTO orders (order_id, order_date, customer_id, order_status, product_id, sales_id) VALUES
(1, '2025-12-01', 1, 'Delivered', 1, 1),
(2, '2025-12-02', 2, 'Pending', 3, 2),
(3, '2025-12-03', 3, 'Shipped', 4, 3),
(4, '2025-12-04', 4, 'Delivered', 5, 4),
(5, '2025-12-05', 5, 'Cancelled', 6, 5),
(6, '2025-12-06', 6, 'Shipped', 7, 1),
(7, '2025-12-07', 7, 'Pending', 2, 1),
(8, '2025-12-08', 8, 'Delivered', 8, 2),
(9, '2025-12-09', 9, 'Shipped', 9, 3),
(10, '2025-12-10', 10, 'Pending', 10, 4);

-- 6. Order Items (10 sample items, linking to orders and products)
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price_per_unit, total_price) VALUES
(1, 1, 1, 1, 500.00, 500.00),
(2, 2, 3, 2, 20.00, 40.00),
(3, 3, 4, 3, 15.00, 45.00),
(4, 4, 5, 1, 80.00, 80.00),
(5, 5, 6, 4, 25.00, 100.00),
(6, 6, 7, 2, 150.00, 300.00),
(7, 7, 2, 1, 1000.00, 1000.00),
(8, 8, 8, 1, 30.00, 30.00),
(9, 9, 9, 2, 40.00, 80.00),
(10, 10, 10, 1, 120.00, 120.00);

-- 7. Payment (10 sample payments)
INSERT INTO payment (payment_id, payment_date, payment_mode, payment_status, order_id) VALUES
(1, '2025-12-02', 'Credit Card', 'Completed', 1),
(2, '2025-12-03', 'Debit Card', 'Pending', 2),
(3, '2025-12-04', 'PayPal', 'Completed', 3),
(4, '2025-12-05', 'Credit Card', 'Completed', 4),
(5, '2025-12-06', 'Cash', 'Cancelled', 5),
(6, '2025-12-07', 'Credit Card', 'Pending', 6),
(7, '2025-12-08', 'PayPal', 'Completed', 7),
(8, '2025-12-09', 'Debit Card', 'Completed', 8),
(9, '2025-12-10', 'Credit Card', 'Pending', 9),
(10, '2025-12-11', 'Cash', 'Completed', 10);

-- 8. Shopping (10 sample shopping records)
INSERT INTO shopping (shopping_id, order_id, delivery_status, shopping_date, return_date) VALUES
(1, 1, 'Delivered', '2025-12-02', NULL),
(2, 2, 'Pending', '2025-12-03', NULL),
(3, 3, 'Shipped', '2025-12-04', NULL),
(4, 4, 'Delivered', '2025-12-05', NULL),
(5, 5, 'Cancelled', '2025-12-06', NULL),
(6, 6, 'Shipped', '2025-12-07', NULL),
(7, 7, 'Pending', '2025-12-08', NULL),
(8, 8, 'Delivered', '2025-12-09', NULL),
(9, 9, 'Shipped', '2025-12-10', NULL),
(10, 10, 'Pending', '2025-12-11', NULL);

--Retrieve all datas
SELECT * FROM customers;
SELECT * FROM category;
SELECT * FROM products;
SELECT * FROM sellers;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payment;
SELECT * FROM shopping;
