--Zomato Problems and solutions using SQL
--1. List all customers
SELECT customer_id, customer_name, reg_date
FROM customer;

--2. Find restaurants in a city
SELECT restaurant_id, restaurant_name, opening_hours
FROM restaurant
WHERE city = 'New York';

--3. Total orders per customer
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customer c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

--4. Orders on a specific date
SELECT order_id, customer_id, restaurant_id, total_amount
FROM orders
WHERE order_date = '2023-10-01';

--5. Most expensive order
SELECT order_id, customer_id, restaurant_id, total_amount
FROM orders
ORDER BY total_amount DESC
LIMIT 1;

--6. Customers who have not ordered
SELECT c.customer_id, c.customer_name
FROM customer c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

--7. Order details with restaurant names
SELECT o.order_id, o.order_item, c.customer_name, r.restaurant_name
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
JOIN restaurant r ON o.restaurant_id = r.restaurant_id;

--8. Delivered orders with rider names
SELECT d.deliever_id, d.order_id, r.rider_name, d.deliever_status
FROM delievers d
JOIN riders r ON d.rider_id = r.rider_id
WHERE d.deliever_status = 'Completed';

--9. Total revenue per restaurant
SELECT r.restaurant_id, r.restaurant_name, SUM(o.total_amount) AS total_revenue
FROM restaurant r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name;

--10. Orders in the last 7 days
SELECT o.order_id, c.customer_name, o.order_date, o.total_amount
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 7 DAY;


--MEDIUM TASK
--Problem 1: Customers with more than 2 orders
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 2;

--Problem 2: Restaurants with revenue greater than 1000
SELECT r.restaurant_id, r.restaurant_name, SUM(o.total_amount) AS total_revenue
FROM restaurant r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
HAVING SUM(o.total_amount) > 1000;

--Problem 3: Orders and their delivery status
SELECT o.order_id, c.customer_name, r.restaurant_name, d.deliever_status
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
JOIN restaurant r ON o.restaurant_id = r.restaurant_id
LEFT JOIN delievers d ON o.order_id = d.order_id;

--Problem 4: Customers who ordered from multiple restaurants
SELECT c.customer_id, c.customer_name, COUNT(DISTINCT o.restaurant_id) AS restaurant_count
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.restaurant_id) > 1;

--Problem 5: Average order amount per customer
SELECT c.customer_id, c.customer_name, AVG(o.total_amount) AS avg_order
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

--Problem 6: Orders delivered late (after 2 hours from order_time)
SELECT o.order_id, o.order_time, d.deliever_time
FROM orders o
JOIN delievers d ON o.order_id = d.order_id
WHERE TIMESTAMPDIFF(MINUTE, o.order_time, d.deliever_time) > 120;

--Problem 7: Total revenue per city
SELECT r.city, SUM(o.total_amount) AS city_revenue
FROM restaurant r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.city;

--Problem 8: Customers who have orders but no deliveries
SELECT c.customer_id, c.customer_name
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN delievers d ON o.order_id = d.order_id
WHERE d.deliever_id IS NULL;

--Problem 9: Orders with total amount above average
SELECT *
FROM orders
WHERE total_amount > (SELECT AVG(total_amount) FROM orders);

--Problem 10: Orders per rider
SELECT r.rider_id, r.rider_name, COUNT(d.deliever_id) AS total_delivers
FROM riders r
LEFT JOIN delievers d ON r.rider_id = d.rider_id
GROUP BY r.rider_id, r.rider_name;

--Difficult SQL Problems (10)
--Problem 1: Top 3 customers by total order amount
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_spent
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 3;

--Problem 2: Restaurants with highest average order value
SELECT r.restaurant_id, r.restaurant_name, AVG(o.total_amount) AS avg_order
FROM restaurant r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
ORDER BY avg_order DESC
LIMIT 5;

--Problem 3: Riders with more than 5 completed deliveries in a week
SELECT r.rider_id, r.rider_name, COUNT(d.deliever_id) AS deliveries
FROM riders r
JOIN delievers d ON r.rider_id = d.rider_id
JOIN orders o ON d.order_id = o.order_id
WHERE d.deliever_status = 'Completed'
  AND o.order_date >= CURDATE() - INTERVAL 7 DAY
GROUP BY r.rider_id, r.rider_name
HAVING COUNT(d.deliever_id) > 5;

--Problem 4: Orders where delivery time was earlier than order time
SELECT o.order_id, o.order_time, d.deliever_time
FROM orders o
JOIN delievers d ON o.order_id = d.order_id
WHERE d.deliever_time < o.order_time;

--Problem 5: Customers with their last order
SELECT c.customer_id, c.customer_name, o.order_id, o.order_date
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_date = (
    SELECT MAX(order_date)
    FROM orders
    WHERE customer_id = c.customer_id
);

--Problem 6: Top 5 most popular items
SELECT order_item, COUNT(*) AS order_count
FROM orders
GROUP BY order_item
ORDER BY order_count DESC
LIMIT 5;

--Problem 7: Revenue per restaurant per month
SELECT r.restaurant_id, r.restaurant_name, DATE_FORMAT(o.order_date, '%Y-%m') AS month, SUM(o.total_amount) AS revenue
FROM restaurant r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name, month
ORDER BY month DESC, revenue DESC;

--Problem 8: Customers who ordered every restaurant
SELECT c.customer_id, c.customer_name
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.restaurant_id) = (SELECT COUNT(*) FROM restaurant);

--Problem 9: Delivers ranked by delivery speed
SELECT d.deliever_id, r.rider_name, o.order_id,
       TIMESTAMPDIFF(MINUTE, o.order_time, d.deliever_time) AS delivery_minutes,
       RANK() OVER (ORDER BY TIMESTAMPDIFF(MINUTE, o.order_time, d.deliever_time)) AS rank
FROM delievers d
JOIN riders r ON d.rider_id = r.rider_id
JOIN orders o ON d.order_id = o.order_id;

--Problem 10: Customers who spent above average per order
SELECT c.customer_id, c.customer_name, AVG(o.total_amount) AS avg_spent
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING AVG(o.total_amount) > (SELECT AVG(total_amount) FROM orders);
--End of the program
