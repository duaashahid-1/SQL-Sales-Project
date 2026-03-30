CREATE DATABASE practice;
use practice;
CREATE TABLE sales_data (
    order_date DATE,
    product VARCHAR(100),
    category VARCHAR(50),
    region VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2)
);
SELECT * FROM sales_data;

-- TOTAL SALES, PROFIT, QUANTITY
SELECT SUM(sales) AS total_sales,
       SUM(profit) AS total_profit,
       SUM(quantity) AS total_quantity
FROM sales_data;

-- SALES BY CATEGORY
SELECT category, SUM(sales) AS total_sales
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;

-- PROFIT BY REGION
SELECT region, SUM(profit) AS total_profit
FROM sales_data
GROUP BY region
ORDER BY total_profit DESC;

-- MONTHLY SALES TREND
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(sales) AS total_sales
FROM sales_data
GROUP BY month
ORDER BY month;

-- TOP 5 PRODUCT
SELECT product, SUM(sales) AS total_sales
FROM sales_data
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;

-- PROFIT MARGIN
SELECT ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin
FROM sales_data;

-- PRODUCT RANKING
SELECT product,
       SUM(sales) AS total_sales,
       RANK() OVER (ORDER BY SUM(sales) DESC) AS rank_position
FROM sales_data
GROUP BY product;

