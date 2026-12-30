-- 1. Revenue, profit and margin
SELECT SUM(sales) AS total_sales, SUM(profit) AS total_profit,
       100.0 * SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin_pct
FROM retail_sales;

-- 2. Performance by category
SELECT category, SUM(sales) AS revenue, SUM(profit) AS profit
FROM retail_sales GROUP BY category ORDER BY revenue DESC;

-- 3. Regional performance
SELECT region, SUM(sales) AS revenue, SUM(profit) AS profit
FROM retail_sales GROUP BY region ORDER BY profit DESC;

-- 4. Monthly sales trend (date syntax may vary by SQL engine)
SELECT EXTRACT(YEAR FROM order_date) AS sales_year,
       EXTRACT(MONTH FROM order_date) AS sales_month,
       SUM(sales) AS revenue
FROM retail_sales
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date)
ORDER BY sales_year, sales_month;

-- 5. Customer value
SELECT customer_id, SUM(sales) AS lifetime_sales, SUM(profit) AS lifetime_profit
FROM retail_sales GROUP BY customer_id ORDER BY lifetime_sales DESC;
