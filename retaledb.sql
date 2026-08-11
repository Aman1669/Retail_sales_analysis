CREATE TABLE sales (
    order_id VARCHAR(50),
    order_date DATE,
    customer_id VARCHAR(50),
    region VARCHAR(50),
    channel VARCHAR(50),
    category VARCHAR(100),
    product VARCHAR(150),
    quantity INTEGER,
    unit_price NUMERIC(10,2),
    revenue NUMERIC(12,2),
    year INTEGER,
    month INTEGER,
    month_name VARCHAR(20),
    quarter INTEGER
);

SELECT * from sales

SELECT
    SUM(revenue) AS total_revenue
FROM sales;

SELECT
    region,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

SELECT
    category,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

SELECT
    channel,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY channel
ORDER BY total_revenue DESC;

SELECT
    product,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

SELECT
    customer_id,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;