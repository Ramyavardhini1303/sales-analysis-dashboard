-- 1. View first 10 rows
SELECT *
FROM supermarket_sales
LIMIT 10;


-- 2. Total number of rows
SELECT COUNT(*) AS total_rows
FROM supermarket_sales;


-- 3. Total Sales
SELECT SUM(sales) AS total_sales
FROM supermarket_sales;


-- 4. Total Gross Income (Profit)
SELECT SUM(gross_income) AS total_profit
FROM supermarket_sales;


-- 5. Total Quantity Sold
SELECT SUM(quantity) AS total_quantity
FROM supermarket_sales;


-- 6. Sales by Product Line
SELECT product_line,
       SUM(sales) AS revenue
FROM supermarket_sales
GROUP BY product_line
ORDER BY revenue DESC;


-- 7. Profit by Product Line
SELECT product_line,
       SUM(gross_income) AS total_profit
FROM supermarket_sales
GROUP BY product_line
ORDER BY total_profit DESC;


-- 8. Sales by City
SELECT city,
       SUM(sales) AS total_sales
FROM supermarket_sales
GROUP BY city
ORDER BY total_sales DESC;


-- 9. Sales by Payment Method
SELECT payment,
       SUM(sales) AS total_sales
FROM supermarket_sales
GROUP BY payment
ORDER BY total_sales DESC;


-- 10. Monthly Sales Trend
SELECT month_name,
       SUM(sales) AS monthly_sales
FROM supermarket_sales
GROUP BY month_name
ORDER BY monthly_sales DESC;


-- 11. Average Rating by Product Line
SELECT product_line,
       AVG(rating) AS average_rating
FROM supermarket_sales
GROUP BY product_line
ORDER BY average_rating DESC;


-- 12. Highest Selling Product Line
SELECT product_line,
       SUM(quantity) AS total_quantity
FROM supermarket_sales
GROUP BY product_line
ORDER BY total_quantity DESC
LIMIT 1;


-- 13. Average Unit Price by Product Line
SELECT product_line,
       AVG(unit_price) AS avg_price
FROM supermarket_sales
GROUP BY product_line
ORDER BY avg_price DESC;


-- 14. Sales by Customer Type
SELECT customer_type,
       SUM(sales) AS total_sales
FROM supermarket_sales
GROUP BY customer_type;


-- 15. Sales by Gender
SELECT gender,
       SUM(sales) AS total_sales
FROM supermarket_sales
GROUP BY gender;


-- 16. Best Rated Product Line
SELECT product_line,
       AVG(rating) AS avg_rating
FROM supermarket_sales
GROUP BY product_line
ORDER BY avg_rating DESC
LIMIT 1;


-- 17. Daily Sales Analysis
SELECT day_name,
       SUM(sales) AS total_sales
FROM supermarket_sales
GROUP BY day_name
ORDER BY total_sales DESC;


-- 18. Average Sales Per Transaction
SELECT AVG(sales) AS avg_sales
FROM supermarket_sales;


-- 19. Most Used Payment Method
SELECT payment,
       COUNT(*) AS usage_count
FROM supermarket_sales
GROUP BY payment
ORDER BY usage_count DESC;


-- 20. Revenue and Profit Together
SELECT product_line,
       SUM(sales) AS revenue,
       SUM(gross_income) AS profit
FROM supermarket_sales
GROUP BY product_line
ORDER BY revenue DESC;