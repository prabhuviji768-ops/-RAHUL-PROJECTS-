--Amazon problems and solutions
--1. List all customers names and addresses
SELECT f_name, t_name, address
FROM customers;

--2. Show all products with their category name
SELECT p.product_name, p.price, c.category_name
FROM products p
JOIN category c ON p.category_id = c.category_id;

--3. Find orders for a specific customer (customer_id = 5)
SELECT *
FROM orders
WHERE customer_id = 5;

--4. Get all pending orders sorted by date
SELECT *
FROM orders
WHERE order_status = 'Pending'
ORDER BY order_date DESC;

--5. Show products with price > 100, sorted descending
SELECT product_name, price
FROM products
WHERE price > 100
ORDER BY price DESC;

--6. Count total orders per customer
SELECT c.customer_id, c.f_name, c.t_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.f_name, c.t_name;

--7. Calculate total revenue from all orders
SELECT SUM(total_price) AS total_revenue
FROM order_items;

--8. Average price of products per category
SELECT c.category_name, AVG(p.price) AS avg_price
FROM products p
JOIN category c ON p.category_id = c.category_id
GROUP BY c.category_name;

--9. Join orders with customer names and product names
SELECT o.order_id, o.order_date, o.order_status, c.f_name, c.t_name, p.product_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

--10.SELECT p.payment_id, p.payment_date, p.payment_status, o.order_id, c.f_name, c.t_name
FROM payment p
JOIN orders o ON p.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE p.payment_mode = 'Credit Card';

--11. List products with their category and seller
SELECT pr.product_name, c.category_name, s.seller_name
FROM products pr
JOIN category c ON pr.category_id = c.category_id
JOIN orders o ON pr.product_id = o.product_id
JOIN sellers s ON o.sales_id = s.seller_id
GROUP BY pr.product_id, c.category_name, s.seller_name;

--12. Find customers with no orders
SELECT c.customer_id, c.f_name, c.t_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

--13. Orders where total order value > 500
SELECT o.order_id, SUM(oi.total_price) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
HAVING SUM(oi.total_price) > 500;

--14. Update order_status to Delivered for orders older than 2025-06-01
UPDATE orders
SET order_status = 'Delivered'
WHERE order_date < '2025-06-01';

--15. Delete shopping records with delivery_status='Returned' and return date before 2025
DELETE FROM shopping
WHERE delivery_status = 'Returned'
AND return_date < '2025-01-01';

--16. Top 5 products by total sales
SELECT p.product_name, SUM(oi.total_price) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 5;

--17. Customers who bought products from >3 categories
SELECT o.customer_id, c.f_name, c.t_name, COUNT(DISTINCT pr.category_id) AS category_count
FROM orders o
JOIN products pr ON o.product_id = pr.product_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.f_name, c.t_name
HAVING COUNT(DISTINCT pr.category_id) > 3;

--18. Total revenue per seller
SELECT s.seller_name, SUM(oi.total_price) AS total_revenue
FROM orders o
JOIN sellers s ON o.sales_id = s.seller_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY s.seller_name;

--19. Monthly sales report for 2025
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(oi.total_price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE YEAR(o.order_date) = 2025
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;


--20. Orders containing products from both Electronics and Clothing categories
SELECT o.order_id
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN category c ON p.category_id = c.category_id
WHERE c.category_name IN ('Electronics','Clothing')
GROUP BY o.order_id
HAVING COUNT(DISTINCT c.category_name) = 2;