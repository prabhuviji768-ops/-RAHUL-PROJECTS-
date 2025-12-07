--Create a database

CREATE DATABASE Apple_datasets;
USE Apple_datasets;

--Create Table Stores,Category,Product,Sales,Warranty

--1. stores — Apple retail store details
DROP TABLE IF EXISTS stores;
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(255) NOT NULL,
    city VARCHAR(255),
    country VARCHAR(255)
);

--2. category — Product category information
DROP TABLE IF EXISTS category;
CREATE TABLE category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL
);

--3. products — Apple product details
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INT,
    launch_date DATE,
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

--4. sales — Product sales in stores
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE NOT NULL,
    store_id INT,
    product_id INT,
    quantity INT NOT NULL,

    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

--5. warranty — Warranty claim information
CREATE TABLE warranty (
    claim_id INT PRIMARY KEY,
    claim_date DATE NOT NULL,
    sale_id INT,

    FOREIGN KEY (sale_id) REFERENCES sales(sale_id)
);

--Store values
INSERT INTO stores (store_id, store_name, city, country) VALUES
(1, 'Apple Fifth Avenue', 'New York', 'USA'),
(2, 'Apple Regent Street', 'London', 'UK'),
(3, 'Apple Shibuya', 'Tokyo', 'Japan'),
(4, 'Apple Dubai Mall', 'Dubai', 'UAE'),
(5, 'Apple Sydney', 'Sydney', 'Australia');

SELECT * FROM stores;
 --Category values
 INSERT INTO category (category_id, category_name) VALUES
(1, 'iPhone'),
(2, 'iPad'),
(3, 'Mac'),
(4, 'Apple Watch'),
(5, 'Accessories');
SELECT * FROM category;

--Product values
INSERT INTO products (product_id, product_name, category_id, launch_date, price) VALUES
(101, 'iPhone 15 Pro', 1, '2023-09-22', 1199.00),
(102, 'iPhone 14', 1, '2022-09-16', 799.00),
(103, 'iPad Pro 12.9', 2, '2022-10-26', 1099.00),
(104, 'MacBook Air M2', 3, '2022-07-15', 1299.00),
(105, 'Apple Watch Series 9', 4, '2023-09-22', 399.00),
(106, 'AirPods Pro (2nd Gen)', 5, '2022-09-23', 249.00);
SELECT * FROM products;

--INSERT INTO sales (sale_id, sale_date, store_id, product_id, quantity) VALUES
(1001, '2024-01-10', 1, 101, 3),
(1002, '2024-01-13', 2, 102, 5),
(1003, '2024-01-15', 3, 104, 2),
(1004, '2024-01-18', 4, 105, 4),
(1005, '2024-01-20', 5, 106, 6),
(1006, '2024-01-22', 1, 103, 1),
(1007, '2024-01-23', 3, 101, 2),
(1008, '2024-01-25', 2, 106, 3);
 SELECT * FROM sales;

 --INSERT INTO warranty (claim_id, claim_date, sale_id) VALUES
(5001, '2024-02-05', 1001),
(5002, '2024-02-10', 1003),
(5003, '2024-02-12', 1005),
(5004, '2024-02-15', 1007),
(5005, '2024-02-16', 1002);
SELECT * FROM warranty;