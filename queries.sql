-- 1. Total Revenue
SELECT SUM(total_amount) AS total_revenue
FROM ecommerce_sales_dataset;

-- 2. Revenue by Region
SELECT region, SUM(total_amount) AS revenue
FROM ecommerce_sales_dataset
GROUP BY region
ORDER BY revenue DESC;

-- 3. Top 5 Customers by Spending
SELECT customer_id, SUM(total_amount) AS total_spent
FROM ecommerce_sales_dataset
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 4. Top 5 Best-Selling Products
SELECT product_id, SUM(quantity) AS total_quantity_sold
FROM ecommerce_sales_dataset
GROUP BY product_id
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- 5. Monthly Revenue Trend
SELECT DATE_TRUNC('month', order_date) AS month,
       SUM(total_amount) AS monthly_revenue
FROM ecommerce_sales_dataset
GROUP BY month
ORDER BY month;

-- 6. Repeat Customers (customers with more than 1 order)
SELECT customer_id, COUNT(DISTINCT order_id) AS orders_count
FROM ecommerce_sales_dataset
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY orders_count DESC;

-- 7. Average Order Value (AOV)
SELECT AVG(total_amount) AS avg_order_value
FROM ecommerce_sales_dataset;

-- 8. Customer Retention Indicator (customers who purchased in multiple months)
SELECT customer_id, COUNT(DISTINCT DATE_TRUNC('month', order_date)) AS active_months
FROM ecommerce_sales_dataset
GROUP BY customer_id
HAVING COUNT(DISTINCT DATE_TRUNC('month', order_date)) > 1
ORDER BY active_months DESC;
