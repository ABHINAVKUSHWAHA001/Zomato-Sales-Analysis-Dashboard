CREATE DATABASE IF NOT EXISTS Zomato;
USE Zomato;

-- TOTAL REVENUE
SELECT SUM(price) AS Total_revenue
FROM sales;

-- TOTAL ORDERS
SELECT count(order_id) AS total_orders
from sales;

-- average rating
SELECT ROUND(AVG(review_rating)) AS AVG_RATING
FROM sales;

-- TOP 10 Restaurant BY revenue
SELECT restaurant_name, sum(price) AS top_revenue
FROM sales 
GROUP BY restaurant_name
ORDER BY top_revenue DESC
Limit 10;

-- Revenue BY city
SELECT restaurant_city, SUM(price) AS city_revenue
FROM sales
GROUP by restaurant_city;

-- ORDER BY CUISINEs
SELECT cuisines, count(*) AS TOTAL_ORDER
FROM sales
GROUP BY cuisines
ORDER BY TOTAL_ORDER DESC;

-- Duplicate customers 
SELECT customer_name, count(*)
FROM sales
GROUP BY customer_name
HAVING count(*) > 1;

-- Payment Method analyze
SELECT cuisines, payment_method, count(*) AS payment_method
FROM sales
GROUP BY cuisines, payment_method;

-- Highest Rated Restaurant
SELECT * FROM sales
ORDER BY Review_rating DESC
Limit 10;

-- Customer Spending More Money
SELECT customer_name,cuisines, SUM(price) AS more_spend_money
FROM sales
GROUP BY customer_name, cuisines
ORDER BY more_spend_money DESC
Limit 10;

-- add column price_category
ALTER TABLE Sales
ADD column Price_Category VARCHAR(20);

SELECT price,
CASE
WHEN price < 500 THEN 'Low'
WHEN price BETWEEN 500 AND 1000 THEN 'Medium'
ELSE 'High'
END AS Price_Category
FROM Sales;

-- add column review_rating 
ALTER TABLE Sales
ADD column Rating_Category VARCHAR(20);

SELECT review_rating,
CASE
WHEN review_rating >= 4.5 THEN 'Excellent'
WHEN review_rating >= 4 THEN 'Good'
ELSE 'Average'
END AS Rating_Category
FROM sales;

-- add column total Bill
ALTER TABLE Sales
ADD column Total_Bill VARCHAR(20); 

SELECT
    price,
    (price * 0.05) AS GST,
    price + (price * 0.05) AS Total_Bill
FROM Sales;

SELECT * FROM sales;