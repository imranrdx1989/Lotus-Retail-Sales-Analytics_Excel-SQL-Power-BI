use lotus_retail;

#2 before refunds KPI calculation
select
	year(order_date) as sales_years, 
	COUNT(DISTINCT(order_id)) as total_orders,
	SUM(total_revenue) as revenue,
    SUM(total_cost) as cost,
    SUM(total_revenue) - sum(total_cost) as profit,
	round(100 * (SUM(total_revenue) - sum(total_cost))/nullif(sum(total_revenue), 0),2) as profit_margin_pct_before_return,
    round(sum(total_revenue)/nullif(COUNT(DISTINCT order_id),0),2) as average_order_value
    from fact_orders_combined
    Group by sales_years
    order by sales_years;

#3 refund analysis
SELECT * from fact_returned_merged;
	Select
		COUNT(distinct return_id) as return_count,
        SUM(return_amount) as total_refunds
        From fact_returned_merged;
        
        