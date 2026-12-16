-- ============================================================================
-- PROJECT #07: E-COMMERCE DATABASE & SALES ANALYSIS (MYSQL)
-- Relational Schema + Business Analytics Queries (FY 2025)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS ecommerce_sales_db;
USE ecommerce_sales_db;

-- 1. RELATIONAL DATABASE SCHEMA (5 Normalized Tables)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(40),
    state VARCHAR(40),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status ENUM('Delivered', 'Cancelled', 'Returned') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method ENUM('UPI', 'Credit Card', 'Debit Card', 'Cash on Delivery', 'Net Banking'),
    payment_amount DECIMAL(12,2) NOT NULL,
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- ============================================================================
-- 2. ANALYTICAL SQL QUERIES
-- ============================================================================

-- Q1: Top 5 City & Category Segments by Net Delivered Revenue (FY 2025)
SELECT 
    c.city,
    p.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS net_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
  AND YEAR(o.order_date) = 2025
GROUP BY c.city, p.category
ORDER BY net_revenue DESC
LIMIT 5;

-- Q2: Order Fulfillment Status Breakdown & Share %
SELECT 
    order_status,
    COUNT(order_id) AS total_orders,
    ROUND(COUNT(order_id) * 100.0 / SUM(COUNT(order_id)) OVER (), 1) AS status_share_pct
FROM orders
WHERE YEAR(order_date) = 2025
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q3: Monthly Order Volume Trend & Month-over-Month (MoM) Growth %
WITH monthly_orders AS (
    SELECT 
        MONTH(order_date) AS month_num,
        DATE_FORMAT(order_date, '%b') AS month_name,
        COUNT(order_id) AS order_volume
    FROM orders
    WHERE YEAR(order_date) = 2025
    GROUP BY MONTH(order_date), DATE_FORMAT(order_date, '%b')
)
SELECT 
    month_name,
    order_volume,
    ROUND((order_volume - LAG(order_volume) OVER (ORDER BY month_num)) * 100.0 /
          NULLIF(LAG(order_volume) OVER (ORDER BY month_num), 0), 1) AS mom_growth_pct
FROM monthly_orders
ORDER BY month_num;

-- Q4: Payment Method Share Across All Transactions
SELECT 
    payment_method,
    COUNT(payment_id) AS transaction_count,
    ROUND(COUNT(payment_id) * 100.0 / SUM(COUNT(payment_id)) OVER (), 1) AS share_pct,
    ROUND(SUM(payment_amount) / 10000000, 2) AS total_value_cr
FROM payments
GROUP BY payment_method
ORDER BY transaction_count DESC;

-- Q5: Top 10 High-Value Repeat Customers (Ranking with DENSE_RANK)
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS lifetime_spend,
    DENSE_RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS customer_rank
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
HAVING COUNT(DISTINCT o.order_id) >= 5
LIMIT 10;
