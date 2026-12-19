# Blinkit SQL Data Analysis

A MySQL analysis of Blinkit quick-commerce data covering products, orders and customers: how much revenue the orders generate, how reliable deliveries are, how customers pay, and which customers and products matter most.

## Problem Statement

Quick-commerce depends on fast, reliable delivery and repeat customers. This project uses SQL to answer business questions about:

- the product catalogue (categories, prices, profit margins),
- order performance (revenue, average order value, delivery status, payment methods),
- customers (segments, top spenders), and
- month-to-month revenue trends.

## Dataset

- **Source:** [Blinkit Sales Dataset on Kaggle](https://www.kaggle.com/datasets/akxiit/blinkit-sales-dataset)
- **Tables:** `customers`, `orders`, `products`
- **Size:** customers: 2,500 rows | orders: 1,061 rows | products: 268 rows
- **Period covered:** March 2023 onward (see monthly revenue query)

## Schema

![ER diagram](er_diagram.png)

**customers** — `customer_id` (PK), customer_name, email, phone, address, area, pincode, registration_date, customer_segment, total_orders, avg_order_value

**orders** — `order_id` (PK), `customer_id` (FK → customers), order_date, delivery_status, order_total, payment_method, delivery_partner_id, store_id, promised_time, actual_time

**products** — `product_id` (PK), product_name, category, brand, price, mrp, margin_percentage, shelf_life_days, min_stock_level, max_stock_level

`customers` and `orders` are linked through `customer_id`. `products` is a standalone reference table: the dataset has no order-items table, so products cannot be linked to individual orders.

## Data Cleaning

**customers (2,500 records)**
- Checked for missing values: none found.
- Checked for duplicate `customer_id` values: none found.
- Checked for identical customer records: none found.
- Phone numbers passed a format check.
- Converted `registration_date` to the `DATE` data type.
- Found 4 repeated email addresses. They belong to different customer IDs with different details, so they were kept rather than deleted.

**orders**
- Changed `order_date` from `DATETIME` to `DATE`.
- Changed `promised_time` and `actual_time` from `DATETIME` to `TIME`, so delivery delays could be calculated in minutes.

**Constraints (all tables)**
- Added a primary key to each table: `customers.customer_id`, `orders.order_id` and `products.product_id`.
- Added a foreign key from `orders.customer_id` to `customers.customer_id`, so every order must belong to an existing customer.

## Analysis (queries.sql)

15 queries, each with a business question in a comment above it:

| Level | Topics |
|---|---|
| Basic | COUNT, SUM, AVG, GROUP BY, ORDER BY, LIMIT |
| Intermediate | INNER JOIN, GROUP BY with aggregates, time calculations |
| Advanced | Window functions (LAG) for month-over-month revenue |

## Key Findings

1. **Revenue and order value:** 1,061 orders generated ₹2,363,299.50 in revenue, an average order value of about ₹2,227.
2. **Delivery performance:** 69.8% of orders (741) are on time, 20.9% (222) are slightly delayed and 9.2% (98) are significantly delayed, so about 30% of orders arrive late.
3. **Payments are evenly split:** Card (₹632,203, 26.8%) and Cash (₹629,978, 26.7%) lead, followed by UPI (23.9%) and Wallet (22.7%). Cash is still about a quarter of revenue.
4. **Most customers have not ordered:** there are 2,500 customers but only 1,061 orders, so at least 1,439 customers have no order. Customers are spread almost evenly across Regular (639), Premium (633), New (628) and Inactive (600) segments.
5. **Revenue is volatile month to month:** it peaked in December 2023 (₹138,020) and September 2023 (₹132,979) and dropped to ₹99,149 in January 2024. March 2023 is the lowest month at ₹62,353 with only 28 orders.
6. **Margins:** frozen and instant products (Frozen Biryani, Frozen Pizza, Frozen Vegetables, Ice Cream, Instant Noodles) earn the highest margin at 40%, while snacks such as chips, biscuits and chocolates earn 35%.

## Recommendations

1. **Reduce late deliveries.** About 30% of orders are late. Break delays down by delivery partner and store to find where they come from.
2. **Re-engage customers who have not ordered.** Target the 600 Inactive and the New customers with offers to turn registered users into buyers.
3. **Plan for peaks and push high-margin items.** Stock up and run promotions ahead of the September and December peaks, and feature the 40%-margin frozen and instant products in bundles.

## Tools Used

- MySQL 8.0 and MySQL Workbench (import, schema, ER diagram, queries)
- SQL: joins, aggregations, CASE logic, window functions
- GitHub for version control

## Repository Structure

```
├── README.md
├── data/               # CSV files (or a link to them)
├── schema.sql          # table definitions
├── queries.sql         # all analysis queries
└── er_diagram.png      # schema diagram
```

## How to Run

1. Create a database: `CREATE DATABASE blinkit;`
2. Run `schema.sql` to create the tables.
3. Import the CSV files from `data/` into the matching tables (Workbench Table Data Import Wizard).
4. Run `queries.sql`.

## Author

Muhammed Shebin P · [GitHub](https://github.com/shebin-shbnn)
