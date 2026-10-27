use lotus_retail;

# 5.1 Overall Sales Performance

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_revenue) AS total_revenue,
    SUM(total_cost) AS total_cost,
    SUM(total_revenue) - SUM(total_cost) AS calculated_profit,
    ROUND(
        (SUM(total_revenue) - SUM(total_cost))
        / NULLIF(SUM(total_revenue), 0) * 100,
        2
    ) AS profit_margin_pct
FROM fact_orders_combined;



# 5.2 Annual Sales Performance

SELECT
    YEAR(order_date) AS sales_year,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_revenue) AS total_revenue,
    SUM(total_cost) AS total_cost,
    SUM(total_revenue) - SUM(total_cost)
        AS calculated_profit,
    ROUND(
        (SUM(total_revenue) - SUM(total_cost))
        / NULLIF(SUM(total_revenue), 0) * 100,
        2
    ) AS profit_margin_pct
FROM fact_orders_combined
GROUP BY YEAR(order_date)
ORDER BY sales_year;

# 5.3 Average Order Value (AOV)
SELECT
    ROUND(
        SUM(total_revenue)
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM fact_orders_combined;

# 5.4 Year-over-Year Revenue Growth

WITH annual_sales AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(total_revenue) AS total_revenue
    FROM fact_orders_combined
    GROUP BY YEAR(order_date)
),
sales_with_previous_year AS (
    SELECT
        sales_year,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue
    FROM annual_sales
)
SELECT
    sales_year,
    total_revenue,
    previous_year_revenue,
    ROUND(
        (total_revenue - previous_year_revenue)
        / NULLIF(previous_year_revenue, 0) * 100,
        2
    ) AS revenue_growth_pct
FROM sales_with_previous_year
ORDER BY sales_year;

# 5.5 Store Performance

SELECT
    s.store_id,
    s.store_name,
    s.city,
    s.district,
    s.region,
    s.opening_year,
    s.size_sqm,
    s.store_type,
    SUM(o.total_revenue) AS total_revenue,
    SUM(o.total_cost) AS total_cost,
    SUM(o.total_revenue) - SUM(o.total_cost)
        AS calculated_profit,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM fact_orders_combined o
JOIN dim_stores s
    ON o.store_id = s.store_id
GROUP BY
    s.store_id,
    s.store_name,
    s.city,
    s.district,
    s.region,
    s.opening_year,
    s.size_sqm,
    s.store_type
ORDER BY total_revenue ASC
limit 3;

# 5.6 Product Performance

SELECT
    p.product_id,
    p.product_name_raw AS product_name,
    p.category,
    p.subcategory,
    p.brand,
    p.unit_price,
    p.unit_cost,
    p.stock_qty,
    p.is_active,
    SUM(d.quantity) AS units_sold,
    SUM(d.line_total_revenue) AS total_revenue,
    SUM(d.line_total_cost) AS total_cost,
    SUM(d.line_total_revenue)
        - SUM(d.line_total_cost) AS calculated_profit
FROM fact_order_details d
JOIN dim_products p
    ON d.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name_raw,
    p.category,
    p.subcategory,
    p.brand,
    p.unit_price,
    p.unit_cost,
    p.stock_qty,
    p.is_active
ORDER BY total_revenue DESC
limit 5;

### 5.7 Customer Analysis

SELECT
    c.customer_id,
    SUM(o.total_revenue) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        SUM(o.total_revenue)
        / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS average_order_value
FROM fact_orders_combined o
JOIN dim_customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_revenue DESC
LIMIT 10;

### 5.8 Returns and Refund Analysis

SELECT
    COUNT(*) AS return_records,
    COUNT(DISTINCT return_id) AS unique_returns,
    SUM(return_amount) AS total_refund_amount
FROM fact_returns;

# Return Reasons
SELECT
    return_reason,
    COUNT(*) AS return_count,
    SUM(return_amount) AS total_refund_amount
FROM fact_returns
GROUP BY return_reason
ORDER BY return_count DESC;

# Refund Methods
SELECT
    refund_method,
    COUNT(*) AS return_count,
    SUM(return_amount) AS total_refund_amount
FROM fact_returns
GROUP BY refund_method
ORDER BY total_refund_amount DESC;

## 5.9 Data Validation
SELECT
    COUNT(*) AS row_count,
    COUNT(order_id) AS non_null_order_ids,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM fact_orders_combined;