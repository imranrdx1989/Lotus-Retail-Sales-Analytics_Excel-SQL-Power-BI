use lotus_retail;

#1. Data Quality Check (As-Of Latest Date)
## As-Of Daily Operations Pipeline: Since this dataset is historical (2022–2024)

	WITH as_of_date AS (
    Select Max(order_date) as today from fact_orders_combined)
    select
		order_status, 
		count(*) as total_rows,
        COUNT(*) - COUNT(order_id) as missing_order_id,
        COUNT(*) - COUNT(total_revenue) as missing_revenue,
        COUNT(*) - COUNT(DISTINCT order_id) as duplicate_order,
        SUM(CASE WHEN total_revenue < 0 THEN 1 ELSE 0 END) as negative_revenue_flags,
        SUM(CASE WHEN total_revenue = 0 THEN 1 ELSE 0 END) as zero_revenue_flags
        from fact_orders_combined
        WHERE order_status IN ('Completed', 'Returned', 'Cancelled')
			AND order_date= (SELECT today FROM as_of_date)
            GROUP BY order_status;
