--1.Find the number of stores in each country.
SELECT country, COUNT(*) AS num_stores
FROM stores
GROUP BY country;

--2.Calculate the total number of units sold by each store.
SELECT s.store_name, SUM(sa.quantity) AS total_units_sold
FROM sales sa
JOIN stores s ON sa.store_id = s.store_id
GROUP BY s.store_name;

--3.Identify how many sales occurred in December 2023.
SELECT COUNT(*) AS december_sales
FROM sales
WHERE sale_date BETWEEN '2023-12-01' AND '2023-12-31';

--4.Determine how many stores have never had a warranty claim filed.
SELECT COUNT(*) AS stores_without_claims
FROM stores st
LEFT JOIN sales sa ON st.store_id = sa.store_id
LEFT JOIN warranty w ON sa.sale_id = w.sale_id
WHERE w.claim_id IS NULL;

--5.Calculate the percentage of warranty claims marked as "Warranty Void".
SELECT 
    (SUM(CASE WHEN claim_status = 'Warranty Void' THEN 1 ELSE 0 END) * 100.0)
    / COUNT(*) AS void_percentage
FROM warranty;

--6. Identify which store had the highest total units sold in the last year.
SELECT st.store_name, SUM(sa.quantity) AS total_units
FROM sales sa
JOIN stores st ON sa.store_id = st.store_id
WHERE sa.sale_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
GROUP BY st.store_name
ORDER BY total_units DESC
LIMIT 1;

--7.Count the number of unique products sold in the last year.
SELECT COUNT(DISTINCT product_id) AS unique_products_sold
FROM sales
WHERE sale_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

--8.Find the average price of products in each category.
SELECT c.category_name, AVG(p.price) AS avg_price
FROM products p
JOIN category c ON p.category_id = c.category_id
GROUP BY c.category_name;

--9.How many warranty claims were filed in 2020?
SELECT COUNT(*) AS claims_2020
FROM warranty
WHERE YEAR(claim_date) = 2020;

--10.For each store, identify the best-selling day (highest quantity sold).
SELECT store_name, sale_date, total_quantity
FROM (
    SELECT st.store_name, sa.sale_date,
           SUM(sa.quantity) AS total_quantity,
           ROW_NUMBER() OVER (PARTITION BY st.store_name ORDER BY SUM(sa.quantity) DESC) AS rn
    FROM sales sa
    JOIN stores st ON sa.store_id = st.store_id
    GROUP BY st.store_name, sa.sale_date
) t
WHERE rn = 1;

--MEDIUM LEVEL
--11.Identify the least selling product in each country for each year.
SELECT country, year, product_name, total_units
FROM (
    SELECT st.country, YEAR(sa.sale_date) AS year, p.product_name,
           SUM(sa.quantity) AS total_units,
           ROW_NUMBER() OVER (PARTITION BY st.country, YEAR(sa.sale_date)
                              ORDER BY SUM(sa.quantity)) AS rn
    FROM sales sa
    JOIN stores st ON sa.store_id = st.store_id
    JOIN products p ON sa.product_id = p.product_id
    GROUP BY st.country, YEAR(sa.sale_date), p.product_name
) x
WHERE rn = 1;

--12.Count warranty claims filed within 180 days of a product sale.
SELECT COUNT(*) AS claims_within_180_days
FROM warranty w
JOIN sales sa ON w.sale_id = sa.sale_id
WHERE DATEDIFF(w.claim_date, sa.sale_date) <= 180;

--13.Warranty claims for products launched in the last 2 years.
SELECT COUNT(*) AS recent_launch_claims
FROM warranty w
JOIN sales sa ON w.sale_id = sa.sale_id
JOIN products p ON sa.product_id = p.product_id
WHERE p.launch_date >= DATE_SUB(CURDATE(), INTERVAL 2 YEAR);

--14.Months where USA sales > 5000 units in last 3 years.
SELECT YEAR(sale_date) AS year, MONTH(sale_date) AS month,
       SUM(quantity) AS total_units
FROM sales sa
JOIN stores st ON sa.store_id = st.store_id
WHERE st.country = 'USA'
  AND sale_date >= DATE_SUB(CURDATE(), INTERVAL 3 YEAR)
GROUP BY YEAR(sale_date), MONTH(sale_date)
HAVING SUM(quantity) > 5000;

--15.Product category with most warranty claims (last 2 years).
SELECT c.category_name, COUNT(*) AS total_claims
FROM warranty w
JOIN sales sa ON w.sale_id = sa.sale_id
JOIN products p ON sa.product_id = p.product_id
JOIN category c ON p.category_id = c.category_id
WHERE w.claim_date >= DATE_SUB(CURDATE(), INTERVAL 2 YEAR)
GROUP BY c.category_name
ORDER BY total_claims DESC
LIMIT 1;


 --Complex Questions

--16.Chance (%) of receiving a warranty claim per purchase by country
SELECT country,
       (COUNT(w.claim_id) * 100.0) / COUNT(sa.sale_id) AS claim_probability
FROM sales sa
JOIN stores st ON sa.store_id = st.store_id
LEFT JOIN warranty w ON sa.sale_id = w.sale_id
GROUP BY country;

--17.Year-by-year growth ratio for each store
SELECT store_name, year, 
       total_units,
       LAG(total_units) OVER (PARTITION BY store_name ORDER BY year) AS prev_year_units,
       (total_units /
        LAG(total_units) OVER (PARTITION BY store_name ORDER BY year)) AS growth_ratio
FROM (
    SELECT st.store_name, YEAR(sa.sale_date) AS year, SUM(sa.quantity) AS total_units
    FROM sales sa
    JOIN stores st ON sa.store_id = st.store_id
    GROUP BY st.store_name, YEAR(sa.sale_date)
) x;

--18.Correlation between product price and warranty claims (last 5 years).
SELECT price_range,
       CORR(price, num_claims) AS correlation_value
FROM (
    SELECT p.price,
           CASE 
              WHEN p.price < 500 THEN 'Under 500'
              WHEN p.price BETWEEN 500 AND 1000 THEN '500-1000'
              WHEN p.price BETWEEN 1000 AND 2000 THEN '1000-2000'
              ELSE '2000+'
           END AS price_range,
           COUNT(w.claim_id) AS num_claims
    FROM products p
    JOIN sales sa ON p.product_id = sa.product_id
    LEFT JOIN warranty w ON sa.sale_id = w.sale_id
    WHERE sa.sale_date >= DATE_SUB(CURDATE(), INTERVAL 5 YEAR)
    GROUP BY p.price
) t
GROUP BY price_range;

--19.Store with the highest % of Paid Repaired claims

SELECT store_name,
       (SUM(CASE WHEN claim_status = 'Paid Repaired' THEN 1 ELSE 0 END) * 100.0) 
       / COUNT(w.claim_id) AS repaired_percentage
FROM warranty w
JOIN sales sa ON w.sale_id = sa.sale_id
JOIN stores st ON sa.store_id = st.store_id
GROUP BY store_name
ORDER BY repaired_percentage DESC
LIMIT 1;

--20.5️⃣ Monthly running total of sales for each store (last 4 years)
SELECT store_name, year, month, monthly_units,
       SUM(monthly_units) OVER (PARTITION BY store_name ORDER BY year, month)
           AS running_total
FROM (
    SELECT st.store_name,
           YEAR(sa.sale_date) AS year,
           MONTH(sa.sale_date) AS month,
           SUM(sa.quantity) AS monthly_units
    FROM sales sa
    JOIN stores st ON sa.store_id = st.store_id
    WHERE sa.sale_date >= DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
    GROUP BY st.store_name, YEAR(sa.sale_date), MONTH(sa.sale_date)
) m
ORDER BY store_name, year, month;


--Toughest question

--Analyze sales trends by periods from launch (0–6, 6–12, 12–18, 18+ months)
SELECT p.product_name,
       CASE 
           WHEN DATEDIFF(sa.sale_date, p.launch_date) <= 180 THEN '0-6 Months'
           WHEN DATEDIFF(sa.sale_date, p.launch_date) <= 360 THEN '6-12 Months'
           WHEN DATEDIFF(sa.sale_date, p.launch_date) <= 540 THEN '12-18 Months'
           ELSE '18+ Months'
       END AS sales_period,
       SUM(sa.quantity) AS total_units
FROM sales sa
JOIN products p ON sa.product_id = p.product_id
GROUP BY p.product_name, sales_period
ORDER BY p.product_name, sales_period;

--End of the program