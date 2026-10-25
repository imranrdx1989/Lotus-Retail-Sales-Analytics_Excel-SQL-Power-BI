-- monthly_sales_seasonality
-- =====================================================================
-- MONTHLY SALES SEASONALITY ANALYSIS (2022-2024)
-- Purpose: Track revenue/order trends by month, calculate MoM & YoY growth
-- Business Use: Identify peak seasons (Q4 spikes), compare YoY performance

use lotus_retail;

SELECT * from fact_orders_combined_combined;

CREATE OR REPLACE VIEW vw_monthly_sales_seasonality AS

SELECT
    sales_month,
    sales_year,
    month_name,
    total_orders,
    total_revenue,
    total_cost,
    gross_profit,
    avg_order_value,
    ROUND(
        CASE 
            WHEN prev_month_revenue IS NULL OR prev_month_revenue = 0 THEN NULL
            ELSE (total_revenue - prev_month_revenue) / prev_month_revenue * 100
        END, 2
    ) AS mom_growth_pct,
    ROUND(
        CASE 
            WHEN prev_year_revenue IS NULL OR prev_year_revenue = 0 THEN NULL
            ELSE (total_revenue - prev_year_revenue) / prev_year_revenue * 100
        END, 2
    ) AS yoy_growth_pct
FROM (
    SELECT
        sales_month, sales_year, month_number, month_name,
        total_orders, total_revenue, total_cost, gross_profit, avg_order_value,
        LAG(total_revenue, 1) OVER (ORDER BY sales_month)  AS prev_month_revenue,
        LAG(total_revenue, 12) OVER (ORDER BY sales_month) AS prev_year_revenue
    FROM (
        SELECT
            DATE_FORMAT(order_date, '%Y-%m-01') AS sales_month,
            YEAR(order_date)                    AS sales_year,
            MONTH(order_date)                   AS month_number,
            DATE_FORMAT(order_date, '%M')       AS month_name,
            COUNT(order_id)                     AS total_orders,
            SUM(total_revenue)                  AS total_revenue,
            SUM(total_cost)                     AS total_cost,
            SUM(total_revenue) - SUM(total_cost) AS gross_profit,
            ROUND(SUM(total_revenue) / NULLIF(COUNT(order_id), 0), 2) AS avg_order_value
        FROM fact_orders_combined
        WHERE order_status = 'Completed'
        GROUP BY 
            YEAR(order_date), MONTH(order_date),
            DATE_FORMAT(order_date, '%Y-%m-01'),
            DATE_FORMAT(order_date, '%M')
    ) AS monthly_sales
) AS sales_with_growth;







SELECT
	date_format(order_date, '%Y-%m') AS sales_months,
    COUNT(DISTINCT order_id) AS order_volume,
    SUM(total_revenue) AS total_sales
    FROM fact_orders_combined
    WHERE order_status = 'Completed'
    GROUP BY date_format(order_date, '%Y-%m')
    ORDER BY sales_months;



