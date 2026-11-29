CREATE DATABASE ecommerce_project;

USE ecommerce_project;


CREATE TABLE ecommerce (
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    state VARCHAR(100),
    country VARCHAR(100),
    market VARCHAR(50),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(12,3),
    shipping_cost DECIMAL(12,2),
    order_priority VARCHAR(30),
    year INT
);



SELECT COUNT(*)
FROM ecommerce;

SELECT *
FROM ecommerce
LIMIT 10;


SELECT
    product_name,
    SUM(profit) AS total_profit
FROM ecommerce
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM ecommerce
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


SELECT
    region,
    SUM(sales) AS total_sales
FROM ecommerce
GROUP BY region
ORDER BY total_sales DESC;

SELECT
    category,
    AVG(profit) AS average_profit
FROM ecommerce
GROUP BY category
ORDER BY average_profit DESC;

SELECT
    category,
    AVG(discount) AS average_discount
FROM ecommerce
GROUP BY category
ORDER BY average_discount DESC;


SELECT
    order_id,
    product_name,
    sales,
    profit
FROM ecommerce
WHERE profit < 0
ORDER BY profit ASC;

SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(sales) AS total_sales
FROM ecommerce
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;
    
    SELECT
    market,
    SUM(sales) AS total_revenue
FROM ecommerce
GROUP BY market
ORDER BY total_revenue DESC;

SELECT
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM ecommerce
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 10;


SELECT
    ship_mode,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce
GROUP BY ship_mode
ORDER BY total_orders DESC;