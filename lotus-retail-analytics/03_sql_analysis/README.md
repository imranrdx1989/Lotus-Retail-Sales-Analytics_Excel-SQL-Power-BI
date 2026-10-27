# Lotus Retail Analytics | SQL Business Analysis

## 1. Overview

This stage of the Lotus Retail Analytics project focuses on analyzing retail sales data using SQL in MySQL Workbench.

Following data cleaning and validation in Excel Power Query and database implementation in MySQL, SQL was used to calculate key performance indicators (KPIs), investigate sales trends, and prepare business insights for Power BI reporting.

The dataset covers retail transactions from 2022 to 2024. All monetary values are expressed in **Egyptian Pounds (EGP)**.

**Database:** `lotus_retail`

## 2. Business Objectives

The analysis aims to answer the following business questions:

- How did revenue and order volume change between 2022 and 2024?
- What were the total costs, calculated profit, and profit margin?
- What was the average order value?
- Which products and stores generated the highest revenue and calculated profit?
- What customer purchasing patterns can be identified?
- What patterns appear in returns and refunds?

## 3. Tools and Technologies

- MySQL
- MySQL Workbench
- SQL

## 4. Database Tables Used

| Table | Description |
|---|---|
| `fact_orders_combined` | Order-level transactions, dates, customers, stores, employees, revenue, and cost |
| `fact_order_details` | Product-level transaction details, quantities, prices, discounts, revenue, and costs |
| `fact_returns` | Return records, return dates, reasons, refund amounts, and refund methods |
| `dim_customers` | Customer attributes |
| `dim_date` | Calendar attributes |
| `dim_employees` | Employee attributes |
| `dim_products` | Product attributes |
| `dim_stores` | Store attributes |

**Currency:** Egyptian Pounds (EGP).

## 5. SQL Analysis

### 5.1 Overall Sales Performance

**Business Question:** What were the total revenue, costs, calculated profit, and profit margin across 2022–2024?

**SQL Query**

```sql
USE lotus_retail;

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
```

**Results**

| KPI | Result |
|---|---:|
| Total Orders | 12,000 |
| Total Revenue | EGP 45,351,907.00 |
| Total Cost | EGP 35,648,150.00 |
| Calculated Profit Before Returns | EGP 9,703,757.00 |
| Profit Margin Before Returns | 21.40% |

**Business Insight**

The business generated approximately **EGP 45.35 million in revenue** and **EGP 9.70 million in calculated profit before returns** over the three-year period. The calculated profit margin before returns was 21.40%.

These results provide a high-level view of sales performance and profitability before accounting for returns and refunds.

*Note: Calculated profit is defined here as total revenue minus total cost. It should not be interpreted as net profit because other operating expenses and adjustments may not be included in the dataset.*

### 5.2 Annual Sales Performance

**Business Question:** How did revenue, order volume, calculated profit, and profit margin change each year?

**SQL Query**

```sql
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
```

**Results**

| Year | Orders | Revenue (EGP) | Cost (EGP) | Calculated Profit (EGP) | Profit Margin |
|---|---:|---:|---:|---:|---:|
| 2022 | 3,955 | 15,254,032.00 | 12,058,200.00 | 3,195,832.00 | 20.95% |
| 2023 | 3,987 | 14,516,634.00 | 11,328,180.00 | 3,188,454.00 | 21.96% |
| 2024 | 4,058 | 15,581,241.00 | 12,261,770.00 | 3,319,471.00 | 21.30% |
| **Total** | **12,000** | **45,351,907.00** | **35,648,150.00** | **9,703,757.00** | **21.40%** |

**Business Insight**

- **2024 recorded the highest annual revenue**, reaching EGP 15,581,241.00.
- Order volume increased each year, from 3,955 orders in 2022 to 4,058 in 2024.
- Revenue declined by 4.83% in 2023 before recovering by 7.33% in 2024.
- Calculated profit was highest in 2024 at EGP 3,319,471.00.
- The highest annual profit margin was recorded in 2023 at 21.96%, despite that year's lower revenue.

The results show that revenue, calculated profit, and profit margin did not move identically. Reviewing product mix, discounting, costs, and store performance could help explain these differences.

### 5.3 Average Order Value (AOV)

**Business Question:** How much revenue did the business generate per order on average?

**SQL Query**

```sql
SELECT
    ROUND(
        SUM(total_revenue)
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM fact_orders_combined;
```

**Result**

| KPI | Result |
|---|---:|
| Average Order Value | EGP 3,779.33 |

**Business Insight**

The average order generated **EGP 3,779.33 in revenue**. Comparing average order value across years, stores, and customer segments could help identify opportunities to increase the value of customer purchases.

### 5.4 Year-over-Year Revenue Growth

**Business Question:** What was the percentage change in revenue compared with the previous year?

**SQL Query**

```sql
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
```

**Results**

| Year | Revenue (EGP) | Revenue Growth |
|---|---:|---:|
| 2022 | 15,254,032.00 | N/A |
| 2023 | 14,516,634.00 | -4.83% |
| 2024 | 15,581,241.00 | +7.33% |

**Business Insight**

Revenue declined by approximately 4.83% in 2023 before increasing by approximately 7.33% in 2024. The 2024 recovery suggests an improvement in sales compared with the previous year.

Investigating product, store, customer, and order-value trends could help identify the factors behind these changes.

### 5.5 Store Performance

**Business Question:** Which stores generated the highest revenue and calculated profit, and how does performance vary by location, store size, and store type?

**SQL Query**

```sql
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
ORDER BY total_revenue DESC;
```

**Results**

The query returned performance data for 15 stores. 
All monetary values below are expressed in Egyptian Pounds (EGP).

**Top 5 Stores by Revenue**

| Store | Store Type | Revenue (EGP) | Calculated Profit (EGP) | Orders |
|---|---|---:|---:|---:|
| Lotus Cairo Festival City | Flagship | 6,070,974.00 | 1,355,794.00 | 1,676 |
| Lotus City Stars | Flagship | 5,467,147.00 | 1,154,287.00 | 1,415 |
| Lotus Mall of Egypt | Flagship | 5,169,056.00 | 1,116,676.00 | 1,580 |
| Lotus Alexandria City Centre | Standard | 4,488,710.00 | 940,440.00 | 1,150 |
| Lotus San Stefano | Standard | 3,843,902.00 | 812,522.00 | 951 |

**Lowest 3 Stores by Revenue**

| Store | Store Type | Revenue (EGP) | Calculated Profit (EGP) | Orders |
|---|---|---:|---:|---:|
| Lotus Sharm Plaza | Standard | 1,320,730.00 | 272,030.00 | 335 |
| Lotus Aswan Plaza | Small | 1,773,858.00 | 382,978.00 | 461 |
| Lotus Luxor Mall | Small | 1,055,343.00 | 241,903.00 | 334 |

**Business Insight**

- **Top-performing store:** Lotus Cairo Festival City ranked first, generating EGP 6.07 million in revenue, EGP 1.36 million in calculated profit, and 1,676 orders.
- **Flagship store performance:** All three flagship stores occupied the top three revenue positions, suggesting that flagship locations are important contributors to overall sales. Further analysis is needed before attributing this result to store type alone.
- **Geographical concentration:** The three highest-revenue stores are located in Greater Cairo, highlighting the importance of this region within the observed store results.
- **Store-level differences:** Revenue and calculated profit varied considerably across the 15 locations. Differences in order volume, customer demand, store size, and local market conditions may warrant further investigation.
- **Profitability comparison:** Revenue alone does not show the full picture. Comparing calculated profit and profit margin by store can help identify locations that generate stronger returns relative to sales.

Overall, Lotus Cairo Festival City was the strongest store by revenue, calculated profit, and order volume in the supplied results. Additional comparisons by store type, size, region, and profit margin could help explain differences in performance.

*Note: Calculated profit is revenue minus cost and is measured before returns and refunds. These results describe observed performance and do not establish that store type, size, or location caused the differences.*

### 5.6 Product Performance

**Business Question:** Which products contributed most to revenue, units sold, and calculated profit?

**SQL Query**

```sql
SELECT
    p.product_id,
    p.product_name,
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
    p.product_name
ORDER BY total_revenue DESC;
```

**Results**

The following products ranked among the highest-revenue products in the supplied query results. All monetary values are expressed in Egyptian Pounds (EGP).

| Product | Brand | Units Sold | Revenue (EGP) | Cost (EGP) | Calculated Profit (EGP) |
| --- | --- | ---: | ---: | ---: | ---: |
| HP Laptop 15 | HP | 32 | 393,360.00 | 336,000.00 | 57,360.00 |
| Apple iPad 10th Gen | Apple | 24 | 324,135.00 | 283,200.00 | 40,935.00 |
| Dell Inspiron 15 3000 | Dell | 22 | 319,605.00 | 261,800.00 | 57,805.00 |
| LG 50 OLED TV 4K | LG | 20 | 296,535.00 | 254,000.00 | 42,535.00 |
| Apple Watch Series 9 | Apple | 24 | 295,040.00 | 247,200.00 | 47,840.00 |

Business Insight

Highest revenue: HP Laptop 15 generated EGP 393,360.00 from 32 units sold, leading the products shown by revenue.

Highest calculated profit among the products shown: Dell Inspiron 15 3000 generated EGP 57,805.00 in calculated profit, exceeding the HP laptop despite generating less revenue.

Electronics contribution: The leading products shown include laptops, a tablet, a television, and a smartwatch. This indicates that electronics products are important contributors among the highest-revenue items in these results.

Revenue versus profitability: The product with the highest revenue does not necessarily generate the highest calculated profit. Both metrics should be considered when evaluating product performance.

Product and inventory management: Category, subcategory, brand, stock quantity, and active status can support further analysis of product assortment and inventory decisions.

Overall, the results highlight strong revenue from electronics products and demonstrate why calculated profit should be considered alongside sales revenue when prioritising products.

Note: Calculated profit is line revenue minus line cost, before returns and refunds. Stock quantity and active status represent the recorded product attributes and should not be interpreted as historical inventory at the time of sale. Confirm the full result set when publishing rankings to ensure the listed products are the actual top five by revenue.

### 5.7 Customer Analysis

**Business Question:** Which customers generated the highest order revenue, and how frequently did they purchase?

**SQL Query**

```sql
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
```

**Results**

Add the top 10 customers and their actual metrics after executing the query. Report revenue and average order value in EGP.

**Business Insight**

Customer-level revenue and order frequency can help identify high-value customers and potential opportunities for retention and loyalty initiatives. Revenue ranking does not necessarily indicate customer profitability.

Further segmentation by purchase frequency and average order value could help reveal different customer purchasing patterns.

### 5.8 Returns and Refund Analysis

**Business Question:** How many returns were recorded, and what was the total refund amount?

**SQL Query**

```sql
SELECT
    COUNT(*) AS return_records,
    COUNT(DISTINCT return_id) AS unique_returns,
    SUM(return_amount) AS total_refund_amount
FROM fact_returns;
```

**Results**

Add the actual return count, unique return count, and refund amount from MySQL Workbench. Report the total refund amount in EGP.

**Business Insight**

The total refund amount indicates the value of recorded refunds. Return counts and refund amounts should be examined together to understand the scale and financial impact of returns.

#### Return Reasons

**Business Question:** Which return reasons were recorded most frequently?

**SQL Query**

```sql
SELECT
    return_reason,
    COUNT(*) AS return_count,
    SUM(return_amount) AS total_refund_amount
FROM fact_returns
GROUP BY return_reason
ORDER BY return_count DESC;
```

**Results**

Add the actual return counts and refund amounts by reason after executing the query. Refund amounts are expressed in EGP.

#### Refund Methods

**Business Question:** Which refund methods were used most frequently, and which accounted for the highest refund amounts?

**SQL Query**

```sql
SELECT
    refund_method,
    COUNT(*) AS return_count,
    SUM(return_amount) AS total_refund_amount
FROM fact_returns
GROUP BY refund_method
ORDER BY total_refund_amount DESC;
```

**Results**

Add the actual return counts and refund amounts by method after executing the query. Refund amounts are expressed in EGP.

**Business Insight**

Return reasons may reveal opportunities to improve product quality, descriptions, fulfillment, or customer experience. Refund-method counts and refund amounts measure different things and should be interpreted separately.

### 5.9 Data Validation

**Business Question:** Are order IDs populated and unique in the combined orders table?

**SQL Query**

```sql
SELECT
    COUNT(*) AS row_count,
    COUNT(order_id) AS non_null_order_ids,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM fact_orders_combined;
```

**Results**

| Validation Metric | Result |
|---|---:|
| Total Rows | 12,000 |
| Non-null Order IDs | 12,000 |
| Distinct Order IDs | 12,000 |

**Business Insight**

The results show that all 12,000 rows have a non-null order ID and that the order IDs are distinct. This supports using `order_id` to identify individual orders in the combined orders table.

However, this check does not establish that all other columns are complete or that every relationship across the database is valid.

## 6. Key Findings

Based on the verified overall and annual results:

- **Total revenue:** EGP 45,351,907.00 across 2022–2024.
- **Total orders:** 12,000.
- **Total cost:** EGP 35,648,150.00.
- **Calculated profit before returns:** EGP 9,703,757.00.
- **Profit margin before returns:** 21.40%.
- **Average order value:** EGP 3,779.33.
- **Highest-revenue year:** 2024, with revenue of EGP 15,581,241.00.
- **Revenue trend:** Revenue declined in 2023 and recovered in 2024.
- **Order trend:** Order volume increased in each of the three years.
- **Highest annual calculated profit:** 2024, at EGP 3,319,471.00.
- **Highest annual profit margin:** 2023, at 21.96%.

These results provide an initial view of retail performance. Product, store, customer, and returns findings should be added after their respective queries have been executed and validated.

## 7. Business Recommendations

Based on the initial findings, the following areas warrant further investigation:

1. **Investigate revenue changes:** Examine what drove the revenue decline in 2023 and recovery in 2024.
2. **Monitor profitability:** Evaluate calculated profit and margin alongside revenue when reviewing pricing and discounts.
3. **Compare store performance:** Investigate differences in store revenue, calculated profit, and order volume.
4. **Review product performance:** Compare product sales, units sold, discounts, and calculated profit.
5. **Understand returns:** Examine return reasons and refund amounts to identify potential improvements in product quality and customer experience.
6. **Maintain data quality:** Continue checking missing identifiers, duplicate records, date formats, and table relationships.
7. **Use consistent currency reporting:** Display monetary KPIs in EGP throughout SQL outputs and Power BI dashboards to maintain consistency.

These are preliminary recommendations and should be refined using the detailed analysis results.

## 8. Limitations

- All monetary values are expressed in Egyptian Pounds (EGP).
- Calculated profit is based on revenue minus cost and is measured before returns and refunds.
- Calculated profit should not be interpreted as net profit because the dataset may not include all operating expenses or financial adjustments.
- Product, store, and customer rankings must be based on actual query outputs.
- Return analysis depends on the completeness and accuracy of return records.
- Joining order-level totals to multiple order-detail rows can inflate results unless the data is aggregated at the appropriate level.
- Findings depend on the accuracy and business meaning of the source fields.
- The available validation confirms order ID completeness and uniqueness, but does not independently validate every field or relationship in the database.

## 9. Conclusion

SQL analysis was used to evaluate Lotus Retail's sales performance across 2022–2024 through revenue, costs, calculated profit, order volume, average order value, and annual growth.

The initial results show that the business generated EGP 45.35 million in revenue and EGP 9.70 million in calculated profit before returns. Revenue recovered in 2024 after declining in 2023, while order volume increased throughout the period.

These findings provide a foundation for further analysis of products, stores, customers, and returns. The validated outputs from this stage can inform Power BI dashboards and support evidence-based business recommendations.

## 10. Related Project Stages

- [Main Project Overview](../README.md)
- [Excel Power Query - Data Cleaning and Validation](../01_excel_power_query/README.md)
- [MySQL - Database Schema and Relationships](../02_sql_schema/README.md)
- [Power BI - Dashboard and Insights](../04_power_bi/README.md)
