CREATE DATABASE retail_analysis;
USE retail_analysis;

#Total Revenue:
SELECT SUM(quantity * price * (1 - discount)) AS total_revenue
FROM customer_purchase_data;


#Revenue By city:
SELECT customer_city,
SUM(quantity * price * (1 - discount)) AS revenue
FROM customer_purchase_data
GROUP BY customer_city
ORDER BY revenue DESC;


#Top 5 Customers:
SELECT customer_city,
SUM(quantity * price * (1 - discount)) AS revenue
FROM customer_purchase_data
GROUP BY customer_city
ORDER BY revenue DESC
LIMIT 5;


#Category performance:
SELECT product_category,
SUM(quantity * price * (1 - discount)) AS revenue
FROM customer_purchase_data
GROUP BY product_category
ORDER BY revenue DESC