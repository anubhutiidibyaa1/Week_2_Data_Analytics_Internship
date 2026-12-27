USE retail_internship;

-- 1. Total rows and date range
SELECT COUNT(*) AS total_transactions, MIN(date) AS start_date, MAX(date) AS end_date FROM sales;

-- 2. Total sales, total gross income, and average rating
SELECT ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(gross_income), 2) AS total_profit, ROUND(AVG(rating), 2) AS avg_rating FROM sales;

-- 3. Sales and profit by city
SELECT city, COUNT(*) AS orders_cnt, ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(gross_income), 2) AS total_profit
FROM sales GROUP BY city ORDER BY total_sales DESC;

-- 4. Sales and profit by branch
SELECT branch, ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(gross_income), 2) AS total_profit
FROM sales GROUP BY branch ORDER BY total_sales DESC;

-- 5. Sales and profit by product line
SELECT product_line, SUM(quantity) AS units_sold, ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(gross_income), 2) AS total_profit
FROM sales GROUP BY product_line ORDER BY total_sales DESC;

-- 6. Average rating by product line
SELECT product_line, ROUND(AVG(rating), 2) AS avg_rating
FROM sales GROUP BY product_line ORDER BY avg_rating DESC;

-- 7. Member vs Normal customer spending
SELECT customer_type, COUNT(*) AS orders_cnt, ROUND(SUM(sales), 2) AS total_sales, ROUND(AVG(sales), 2) AS avg_ticket
FROM sales GROUP BY customer_type ORDER BY total_sales DESC;

-- 8. Sales and units by gender
SELECT gender, COUNT(*) AS orders_cnt, SUM(quantity) AS units_sold, ROUND(SUM(sales), 2) AS total_sales
FROM sales GROUP BY gender ORDER BY total_sales DESC;

-- 9. Payment method breakdown
SELECT payment, COUNT(*) AS tx_count, ROUND(SUM(sales), 2) AS total_sales
FROM sales GROUP BY payment ORDER BY tx_count DESC;

-- 10. Monthly revenue and profit trend
SELECT DATE_FORMAT(date, '%Y-%m') AS year_month_val, ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(gross_income), 2) AS total_profit
FROM sales GROUP BY year_month_val ORDER BY year_month_val;

-- 11. Sales by day of week
SELECT DAYNAME(date) AS day_name, COUNT(*) AS orders_cnt, ROUND(SUM(sales), 2) AS total_sales
FROM sales GROUP BY day_name, DAYOFWEEK(date) ORDER BY DAYOFWEEK(date);

-- 12. Top 10 highest-value invoices
SELECT invoice_id, date, city, product_line, sales, gross_income
FROM sales ORDER BY sales DESC LIMIT 10;

-- 13. City x Product Line sales matrix
SELECT city, product_line, ROUND(SUM(sales), 2) AS total_sales
FROM sales GROUP BY city, product_line ORDER BY city, total_sales DESC;

-- 14. Customer type x Payment method preference
SELECT customer_type, payment, COUNT(*) AS tx_count
FROM sales GROUP BY customer_type, payment ORDER BY customer_type, tx_count DESC;

-- 15. Average unit price and quantity by product line
SELECT product_line, ROUND(AVG(unit_price), 2) AS avg_unit_price, ROUND(AVG(quantity), 2) AS avg_qty
FROM sales GROUP BY product_line ORDER BY avg_unit_price DESC;

-- 16. Rating tier distribution
SELECT CASE WHEN rating >= 8 THEN 'High (8+)' WHEN rating >= 6 THEN 'Mid (6-7.9)' ELSE 'Low (<6)' END AS rating_tier,
       COUNT(*) AS orders_cnt, ROUND(SUM(sales), 2) AS total_sales
FROM sales GROUP BY rating_tier ORDER BY orders_cnt DESC;

-- 17. Gross margin check (min, avg, max)
SELECT ROUND(MIN(gross_margin_pct), 4) AS min_margin, ROUND(AVG(gross_margin_pct), 4) AS avg_margin, ROUND(MAX(gross_margin_pct), 4) AS max_margin
FROM sales;

-- 18. City with highest average rating
SELECT city, ROUND(AVG(rating), 2) AS avg_rating, ROUND(SUM(gross_income), 2) AS total_profit
FROM sales GROUP BY city ORDER BY avg_rating DESC;

-- 19. Product lines below overall average sales
SELECT product_line, ROUND(SUM(sales), 2) AS line_sales
FROM sales
GROUP BY product_line
HAVING SUM(sales) < (SELECT AVG(line_total) FROM (SELECT SUM(sales) AS line_total FROM sales GROUP BY product_line) t)
ORDER BY line_sales ASC;

-- 20. Cumulative sales over time (window function)
SELECT date, ROUND(SUM(sales), 2) AS daily_sales,
       ROUND(SUM(SUM(sales)) OVER (ORDER BY date), 2) AS running_total_sales
FROM sales GROUP BY date ORDER BY date;

BUSINESS OBSERVATIONS:


1. Food & Beverages is the Top Performer: It leads in overall revenue (55,111.50), total profit (2,673.68), and customer satisfaction (7.11 rating), making it the strongest category to prioritize for inventory and promotions.
2. Health & Beauty Needs Targeted Growth: It ranks lowest in revenue (49,193.84) and units sold (854), yet maintains a solid 7.00 customer rating—indicating strong product satisfaction that could benefit from better marketing or visibility rather than product changes.
3. Naypyitaw (Giza Branch) Drives the Highest Profit: While Yangon leads slightly in total sales and order volume (340 orders), Naypyitaw generates the highest total profit (5,265.33) and highest customer rating (7.07), showing stronger basket profitability.

