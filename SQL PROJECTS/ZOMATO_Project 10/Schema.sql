--Zomato Project using SQL
--Database Setup
CREATE DATABASE zomato;
USE zomato;
--create table
DROP TABLE IF EXISTS customer;
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    reg_date DATE
);
DROP TABLE IF EXISTS restaurant;
CREATE TABLE restaurant (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(100),
    opening_hours VARCHAR(55)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_item VARCHAR(100),
    order_date DATE,
    order_time TIME,
    order_status VARCHAR(55),
    total_amount FLOAT,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurant(restaurant_id)
);
DROP TABLE IF EXISTS riders;
CREATE TABLE riders (
    rider_id INT PRIMARY KEY,
    rider_name VARCHAR(100),
    sign_up DATE
);
DROP TABLE IF EXISTS delivers;
CREATE TABLE delivers (
    deliver_id INT PRIMARY KEY,
    order_id INT,
    deliver_status VARCHAR(35),
    deliver_time TIME,
    rider_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (rider_id) REFERENCES riders(rider_id)
);

--retrieve all table
SELECT * FROM customer;
SELECT * from restaurant;
SELECT * FROM orders;
SELECT * FROM riders;
SELECT * FROM delivers;

--Insert Query values

INSERT INTO customer (customer_id, customer_name, reg_date) VALUES
(1, 'Alice Johnson', '2023-01-15'),
(2, 'Bob Smith', '2023-02-20'),
(3, 'Charlie Brown', '2023-03-05'),
(4, 'Diana Prince', '2023-04-10'),
(5, 'Ethan Hunt', '2023-05-12');
INSERT INTO restaurant (restaurant_id, restaurant_anme, city, opening_hours) VALUES
(1, 'Pizza Palace', 'New York', '10:00-22:00'),
(2, 'Sushi World', 'Los Angeles', '11:00-23:00'),
(3, 'Burger Town', 'Chicago', '09:00-21:00');
INSERT INTO riders (rider_id, rider_name, sign_up) VALUES
(1, 'John Rider', '2022-06-12'),
(2, 'Mary Wheels', '2022-07-18'),
(3, 'Steve Dash', '2022-08-22');
INSERT INTO orders (order_id, customer_id, restaurant_id, order_item, order_date, order_time, order_status, total_amount) VALUES
(1, 1, 2, 'Sushi Combo', '2023-10-01', '12:30:00', 'Delivered', 25.50),
(2, 3, 1, 'Pepperoni Pizza', '2023-10-01', '13:00:00', 'Pending', 15.75),
(3, 5, 3, 'Cheeseburger Meal', '2023-10-02', '14:15:00', 'Delivered', 12.00);
INSERT INTO delievers (deliever_id, order_id, deliever_status, deliever_time, rider_id) VALUES
(1, 1, 'Completed', '13:00:00', 2),
(2, 2, 'Pending', '13:30:00', 1),
(3, 3, 'Completed', '14:45:00', 3);

