-- total script
-- ====================================================================
ALTER TABLE fact_returned_merged 
    CHANGE COLUMN `fact_order_details.unit_price` unit_price DECIMAL(12,2),
    CHANGE COLUMN `fact_order_details.unit_cost` unit_cost DECIMAL(12,2),
    CHANGE COLUMN `fact_order_details.selling_price` selling_price DECIMAL(12,2),
    CHANGE COLUMN `fact_order_details.quantity` quantity INT,
    CHANGE COLUMN `fact_order_details.product_id` product_id VARCHAR(30),
    CHANGE COLUMN `fact_order_details.line_total_revenue` line_total_revenue DECIMAL(12,2),
    CHANGE COLUMN `fact_order_details.line_total_cost` line_total_cost DECIMAL(12,2),
    CHANGE COLUMN `fact_order_details.discount_pct` discount_pct DECIMAL(5,2),
    CHANGE COLUMN `fact_order_details.detail_id` detail_id VARCHAR(30);

use lotus_retail;

DESCRIBE fact_returned_merged;

#top_products_by_revenue.

SELECT
    p.product_id,
    p.product_name_raw AS product_name,
    p.category,
    p.brand,
    COUNT(DISTINCT od.`fact_order_details.order_id`) AS total_orders,
    SUM(od.quantity) AS total_units_sold,
    SUM(od.line_total_revenue) AS total_revenue,
    SUM(od.line_total_revenue) - SUM(od.line_total_cost) AS gross_profit,
    RANK() OVER (ORDER BY SUM(od.line_total_revenue) DESC) AS revenue_rank
FROM fact_returned_merged od
JOIN dim_products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name_raw, p.category, p.brand
ORDER BY revenue_rank
LIMIT 20;

#product_return_analysis
SELECT
    p.product_id,
    p.product_name_raw AS product_name,
    p.category,
    p.brand,
    SUM(od.quantity) AS total_units_sold,
    SUM(od.line_total_revenue) AS total_revenue,
    SUM(CASE WHEN od.return_id IS NOT NULL THEN od.quantity ELSE 0 END) AS returned_units,
    SUM(COALESCE(od.return_amount, 0)) AS total_refund_amount,
    ROUND(SUM(CASE WHEN od.return_id IS NOT NULL THEN od.quantity ELSE 0 END)
        / NULLIF(SUM(od.quantity), 0) * 100, 2) AS unit_return_rate_pct,
    ROUND(SUM(COALESCE(od.return_amount,0))
        / NULLIF(SUM(od.line_total_revenue), 0) * 100, 2) AS revenue_return_rate_pct
FROM fact_returned_merged od
JOIN dim_products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name_raw, p.category, p.brand
HAVING returned_units > 0
ORDER BY unit_return_rate_pct DESC;

#monthly_tactical/category_performance
SELECT
    p.category,
    p.subcategory,
    COUNT(DISTINCT od.`fact_order_details.order_id`) AS total_orders,
    SUM(od.quantity) AS units_sold,
    SUM(od.line_total_revenue) AS total_revenue,
    SUM(od.line_total_revenue) - SUM(od.line_total_cost) AS gross_profit,
    ROUND((SUM(od.line_total_revenue) - SUM(od.line_total_cost))
        / NULLIF(SUM(od.line_total_revenue),0) * 100, 2) AS margin_pct,
    ROUND(AVG(od.discount_pct), 2) AS avg_discount_pct
FROM fact_returned_merged od
JOIN dim_products p ON od.product_id = p.product_id
GROUP BY p.category, p.subcategory
ORDER BY total_revenue DESC;


#monthly_tactical/store_efficiency
SELECT
    s.store_id, s.store_name, s.region, s.store_type, s.size_sqm, s.opening_year,
    COUNT(f.order_id) AS total_orders,
    SUM(f.total_revenue) AS total_revenue,
    ROUND(SUM(f.total_revenue)/NULLIF(s.size_sqm,0),2) AS revenue_per_sqm,
    ROUND(SUM(f.total_revenue)/NULLIF(COUNT(f.order_id),0),2) AS avg_order_value,
    RANK() OVER (ORDER BY SUM(f.total_revenue)/NULLIF(s.size_sqm,0) DESC) AS efficiency_rank
FROM fact_orders_combined f
JOIN dim_stores s ON f.store_id = s.store_id
WHERE f.order_status = 'Completed'
GROUP BY s.store_id, s.store_name, s.region, s.store_type, s.size_sqm, s.opening_year
ORDER BY efficiency_rank;

#yearly_strategic/loyalty_tier_value
SELECT
    c.loyalty_tier,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(f.order_id) AS total_orders,
    SUM(f.total_revenue) AS total_revenue,
    ROUND(SUM(f.total_revenue)/NULLIF(COUNT(DISTINCT c.customer_id),0),2) AS revenue_per_customer,
    ROUND(COUNT(f.order_id)/NULLIF(COUNT(DISTINCT c.customer_id),0),2) AS orders_per_customer,
    ROUND(SUM(f.total_revenue)/NULLIF(COUNT(f.order_id),0),2) AS avg_order_value
FROM dim_customers c
LEFT JOIN fact_orders_combined f 
    ON c.customer_id = f.customer_id AND f.order_status = 'Completed'
GROUP BY c.loyalty_tier
ORDER BY revenue_per_customer DESC;

#adhoc_deep_dives/employee_productivity.sql
SELECT
    e.employee_id,
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    e.role, s.store_name, s.region,
    e.monthly_salary_egp,
    COUNT(f.order_id) AS total_orders,
    SUM(f.total_revenue) AS total_revenue,
    ROUND(SUM(f.total_revenue)/NULLIF(COUNT(f.order_id),0),2) AS avg_order_value,
    ROUND(SUM(f.total_revenue)/NULLIF(e.monthly_salary_egp,0),2) AS revenue_per_salary_egp,
    RANK() OVER (PARTITION BY s.region ORDER BY SUM(f.total_revenue) DESC) AS rank_in_region
FROM fact_orders_combined f
JOIN dim_employees e ON f.employee_id = e.employee_id
JOIN dim_stores s ON e.store_id = s.store_id
WHERE f.order_status = 'Completed'
GROUP BY e.employee_id, employee_name, e.role, s.store_name, s.region, e.monthly_salary_egp
ORDER BY total_revenue DESC;

#adhoc_deep_dives/payment_method_mix
SELECT
    f.payment_method,
    c.region,
    c.loyalty_tier,
    COUNT(f.order_id) AS total_orders,
    SUM(f.total_revenue) AS total_revenue,
    ROUND(SUM(f.total_revenue)/NULLIF(COUNT(f.order_id),0),2) AS avg_order_value,
    ROUND(COUNT(f.order_id) * 100.0 
        / SUM(COUNT(f.order_id)) OVER (PARTITION BY c.region), 2) AS pct_of_region_orders
FROM fact_orders_combined f
JOIN dim_customers c ON f.customer_id = c.customer_id
WHERE f.order_status = 'Completed'
GROUP BY f.payment_method, c.region, c.loyalty_tier
ORDER BY c.region, total_revenue DESC;

#adhoc_deep_dives/customer_demographics
SELECT
    c.gender,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.birth_date, CURDATE()) < 25 THEN '18-24'
        WHEN TIMESTAMPDIFF(YEAR, c.birth_date, CURDATE()) < 35 THEN '25-34'
        WHEN TIMESTAMPDIFF(YEAR, c.birth_date, CURDATE()) < 45 THEN '35-44'
        WHEN TIMESTAMPDIFF(YEAR, c.birth_date, CURDATE()) < 55 THEN '45-54'
        ELSE '55+'
    END AS age_band,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(f.order_id) AS total_orders,
    SUM(f.total_revenue) AS total_revenue,
    ROUND(SUM(f.total_revenue)/NULLIF(COUNT(DISTINCT c.customer_id),0),2) AS revenue_per_customer
FROM dim_customers c
JOIN fact_orders_combined f ON c.customer_id = f.customer_id
WHERE f.order_status = 'Completed' AND c.birth_date IS NOT NULL
GROUP BY c.gender, age_band
ORDER BY total_revenue DESC;

