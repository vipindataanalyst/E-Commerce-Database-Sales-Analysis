# E-Commerce Database & Sales Analysis (MySQL)

An end-to-end **MySQL** relational database and sales analytics project evaluating **128,450 orders**, **310,000 order items**, and **45,200 customers** across **2,640 products** in FY 2025—covering city-category revenue rankings, monthly order volume trends, payment mode distribution, and order fulfillment efficiency.

## Analytics Preview
![E-Commerce Database & Sales Analysis](ecommerce_mysql_dashboard.png)

## Database Schema Overview
| Table Name | Record Count | Primary Role |
| :--- | :--- | :--- |
| **`customers`** | 45,200 | Customer profiles, cities, and signup dates |
| **`orders`** | 128,450 | Order headers, timestamps, and fulfillment status |
| **`order_items`** | 310,000 | Line-item quantities and unit pricing |
| **`products`** | 2,640 | Product catalog, categories, and SKU details |
| **`payments`** | 128,450 | Payment modes (UPI, Cards, COD, Net Banking) and settlement status |

## Key Performance Indicators (FY 2025)
| Metric | Value |
| :--- | :--- |
| **Total Customers** | 45,200 |
| **Total Orders** | 128,450 (310,000 Line Items) |
| **Net Delivered Revenue** | ₹13.24 Cr |
| **Delivery Success Rate** | 87.0% (111,752 Delivered) |
| **Average Order Value (AOV)** | ₹1,185 |

## Top 5 City & Category Segments (SQL Query Output)
| City | Category | Total Orders | Net Revenue |
| :--- | :--- | :--- | :--- |
| **Delhi NCR** | Electronics | 4,820 | ₹42,18,500.00 |
| **Mumbai** | Fashion & Apparel | 4,190 | ₹38,96,200.00 |
| **Bengaluru** | Electronics | 3,740 | ₹35,92,100.00 |
| **Jaipur** | Home & Kitchen | 2,610 | ₹18,45,000.00 |
| **Pune** | Accessories | 2,290 | ₹14,12,800.00 |

## Key Business Insights
- **Metro Electronics Demand:** **Delhi NCR (₹42.19 L)** and **Bengaluru (₹35.92 L)** led Electronics revenue, while **Mumbai** topped Fashion & Apparel at **₹38.96 L**.
- **Festive Order Surge:** Monthly order volume climbed steadily from **8.4k (Jan)** to a Q4 festive peak in **November (14.1k)** and **October (13.4k)**.
- **Digital Payment Dominance:** **UPI (46.2%)** and **Credit Card (23.5%)** together drove **69.7%** of all transactions, while Cash on Delivery accounted for **11.4%**.
- **Fulfillment Health:** **87.0%** of orders were successfully delivered, with **7.5% Cancelled (9,634)** and **5.5% Returned (7,064)**.

## Repository Files
- `README.md` – Project overview, database schema, KPIs, and insights
- `ecommerce_mysql_dashboard.png` – High-resolution MySQL analytics visual
- `ecommerce_sales_analysis.sql` – Complete MySQL DDL schema and business queries (Joins, CTEs, Window Functions)
- `ecommerce_sql_summary.csv` – Aggregated SQL query outputs by city, category, payment method, and status

## Tools & Skills Used
- **MySQL** (Database Design, Multi-Table Joins, CTEs, Window Functions, Indexing, Aggregations)
