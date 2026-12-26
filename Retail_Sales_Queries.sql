DESCRIBE superstore;
SELECT COUNT(*) FROM superstore;
USE superstore_db;

DESCRIBE superstore;

SELECT COUNT(*) FROM superstore;

DESCRIBE superstore;
SELECT COUNT(*) AS total_records
FROM superstore;
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM superstore;
SELECT
    SUM(sales) AS total_revenue
FROM superstore;
SELECT
    AVG(sales) AS average_sales
FROM superstore;
SELECT
    MAX(sales) AS highest_sale,
    MIN(sales) AS lowest_sale
FROM superstore;
SELECT SUM(quantity) AS total_units_sold
FROM superstore;
SELECT AVG(quantity) AS average_quantity
FROM superstore;
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM superstore;
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM superstore;
SELECT SUM(profit) AS total_profit
FROM superstore;
SELECT AVG(profit) AS average_profit
FROM superstore;
SELECT SUM(total_cost) AS total_cost
FROM superstore;
SELECT AVG(total_cost) AS average_cost
FROM superstore;
SELECT AVG(profit_margin_pct) AS average_profit_margin
FROM superstore;
SELECT
    category,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY category;
SELECT
    region,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY region
ORDER BY total_revenue DESC;
SELECT
    segment,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY segment
ORDER BY total_revenue DESC;
SELECT
    category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;
SELECT
    ship_mode,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY ship_mode
ORDER BY total_revenue DESC;

SELECT
    product_name,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    product_name,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY product_name
ORDER BY total_revenue ASC
LIMIT 10;

SELECT
    product_name,
    category,
    sales,
    profit
FROM superstore
WHERE category = 'Furniture'
LIMIT 10;

SELECT
    product_name,
    sales,
    profit
FROM superstore
WHERE sales > 1000
LIMIT 10;

SELECT
    product_name,
    sales,
    profit
FROM superstore
WHERE category = 'Furniture'
AND profit < 0
LIMIT 10;

SELECT
    product_name,
    category,
    sales
FROM superstore
WHERE category = 'Furniture'
OR category = 'Technology'
LIMIT 10;

SELECT
    product_name,
    sales,
    profit
FROM superstore
WHERE sales BETWEEN 500 AND 1000
LIMIT 10;

SELECT
    product_name,
    category,
    sales
FROM superstore
WHERE category IN ('Furniture', 'Technology')
LIMIT 10;

SELECT
    product_name,
    category,
    sales
FROM superstore
WHERE product_name LIKE 'Canon%'
LIMIT 10;

SELECT COUNT(*) AS missing_customer_ids
FROM superstore
WHERE customer_id IS NULL;

SELECT
    product_name,
    sales
FROM superstore
ORDER BY sales DESC
LIMIT 5;

SELECT
    product_name,
    sales
FROM superstore
ORDER BY sales ASC
LIMIT 5;

SELECT COUNT(*) AS available_customer_ids
FROM superstore
WHERE customer_id IS NOT NULL;

SELECT
    category,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY category
HAVING SUM(sales) > 700000;

SELECT
    product_name,
    sales,
    profit,
    CASE
        WHEN profit > 0 THEN 'Profitable'
        WHEN profit < 0 THEN 'Loss'
        ELSE 'Break-even'
    END AS profit_status
FROM superstore
LIMIT 10;

CREATE VIEW customer_details AS
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM superstore;

SELECT *
FROM customer_details
LIMIT 10;

SELECT
    s.order_id,
    s.customer_id,
    c.customer_name,
    c.segment,
    s.sales,
    s.profit
FROM superstore s
INNER JOIN customer_details c
    ON s.customer_id = c.customer_id
LIMIT 10;

SELECT
    s.order_id,
    s.customer_id,
    c.customer_name,
    c.segment,
    s.sales,
    s.profit
FROM superstore s
INNER JOIN customer_details c
    ON s.customer_id = c.customer_id
LIMIT 10;

SELECT
    s.order_id,
    s.customer_id,
    c.customer_name,
    s.sales
FROM superstore s
LEFT JOIN customer_details c
    ON s.customer_id = c.customer_id
LIMIT 10;

SELECT
    c.customer_id,
    c.customer_name,
    c.segment,
    s.order_id,
    s.sales
FROM superstore s
RIGHT JOIN customer_details c
    ON s.customer_id = c.customer_id
LIMIT 10;

SELECT
    c.customer_id,
    c.customer_name,
    SUM(s.sales) AS total_revenue
FROM customer_details c
INNER JOIN superstore s
    ON c.customer_id = s.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    product_name,
    sales
FROM superstore
WHERE sales > (
    SELECT AVG(sales)
    FROM superstore
)
ORDER BY sales DESC
LIMIT 10;

WITH category_sales AS (
    SELECT
        category,
        SUM(sales) AS total_revenue
    FROM superstore
    GROUP BY category
)
SELECT
    category,
    total_revenue
FROM category_sales
ORDER BY total_revenue DESC;

WITH category_sales AS (
    SELECT
        category,
        SUM(sales) AS total_revenue
    FROM superstore
    GROUP BY category
)
SELECT
    category,
    total_revenue
FROM category_sales
ORDER BY total_revenue DESC;

SELECT
    category,
    SUM(sales) AS total_revenue,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS revenue_rank
FROM superstore
GROUP BY category;

SELECT product_name, category
FROM superstore;

SELECT DISTINCT category
FROM superstore;

SELECT DISTINCT region
FROM superstore;

SELECT *
FROM superstore
WHERE region = 'West';

SELECT
    product_name,
    SUM(quantity) AS total_quantity_sold
FROM superstore
GROUP BY product_name
ORDER BY total_quantity_sold DESC;

SELECT
    region,
    COUNT(*) AS transaction_count
FROM superstore
GROUP BY region
ORDER BY transaction_count DESC;

SELECT *
FROM superstore;

SELECT
    SUM(sales) / COUNT(DISTINCT order_id)
    AS average_transaction_sales
FROM superstore;

# TASK 4 - BUSINESS OBSERVATIONS

# OBSERVATION 1: HIGHEST-PERFORMING PRODUCT CATEGORY
# Technology is the highest-performing product category, generating
# total sales of $836,154.10 and total profit of $145,455.66.
# Office Supplies generated sales of $719,046.99 and profit of
# $122,490.88, while Furniture generated sales of $741,999.98
# but a much lower profit of $18,451.25.
# Technology leads in both sales and profit.

# OBSERVATION 2: HIGHEST-PERFORMING SALES REGION
# The West region is the highest-performing sales region,
# generating total sales of $725,457.93.
# It is followed by the East region with $678,781.36,
# Central with $501,239.88, and South with $391,721.90.
# The West region contributes the highest sales among all regions.

# OBSERVATION 3: PRODUCTS OR CATEGORIES REQUIRING IMPROVEMENT
# Furniture requires improvement because it generates
# $741,999.98 in sales but only $18,451.25 in profit.
# This indicates a comparatively low profit contribution
# despite having substantial sales.
# The business should review product pricing, discounts,
# and costs in the Furniture category to improve profitability.

# ==========================================
# BUSINESS METRICS RESULTS
# ==========================================

# 1. TOTAL NUMBER OF RECORDS
# Total records: 9,994

# 2. TOTAL NUMBER OF ORDERS
# Total unique orders: 5,009

# 3. TOTAL SALES
# Total sales: $2,297,201.07

# 4. TOTAL PROFIT
# Total profit: $286,397.79

# 5. AVERAGE TRANSACTION SALES
# Average sales per order: $458.61

# 6. HIGHEST SALES VALUE
# Highest individual sales value: $22,638.48

# 7. LOWEST SALES VALUE
# Lowest individual sales value: $0.44

# 8. TOTAL QUANTITY SOLD
# Total quantity sold: 37,873 units

# 9. CATEGORY-WISE SALES
# Technology: $836,154.10
# Furniture: $741,999.98
# Office Supplies: $719,046.99

# 10. REGION-WISE SALES
# West: $725,457.93
# East: $678,781.36
# Central: $501,239.88
# South: $391,721.90

# 11. CATEGORY-WISE PROFIT
# Technology: $145,455.66
# Office Supplies: $122,490.88
# Furniture: $18,451.25

# 12. REGION-WISE TRANSACTION COUNT
# West: 3,203
# East: 2,848
# Central: 2,323
# South: 1,620

# 13. HIGHEST-SELLING PRODUCT
# Canon imageCLASS 2200 Advanced Copier
# Total sales: $61,599.83

# ==========================================
# END OF BUSINESS METRICS RESULTS
# ==========================================