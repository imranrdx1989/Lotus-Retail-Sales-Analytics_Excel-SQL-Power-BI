use lotus_retail;

#2 daily_sales_snapshot
## As-Of Daily Operations Pipeline: Since this dataset is historical (2022–2024)

	WITH as_of_date AS (
    SELECT Max(order_date) as today from fact_orders_combined
    ) 
    SELECT order_status, order_date,
    COUNT(DISTINCT order_id) as order_volume,
    SUM(total_revenue) as total_sales
    FROM fact_orders_combined
    WHERE order_status IN ('Completed', 'Returned', 'Cancelled')
		AND order_date = (SELECT today FROM as_of_date)
    GROUP BY order_status, order_date;
		
        
	# sales_performance 
    
    	WITH as_of_date AS (
    SELECT Max(order_date) as today from fact_orders_combined
    ) 
    SELECT order_date,
    COUNT(DISTINCT order_id) as order_volume,
    SUM(total_revenue) as total_sales
    FROM fact_orders_combined
    WHERE order_status = 'Completed'
		AND order_date = (SELECT today FROM as_of_date)
        GROUP BY order_date;
		