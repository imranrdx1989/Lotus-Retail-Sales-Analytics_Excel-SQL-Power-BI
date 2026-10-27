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
- (View the complete, executable script for this query in /03_sql_analysis/annual_sales.sql)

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
| --- | --- | ---: | ---: | ---: |
| Lotus Luxor Mall | Small | 1,055,343.00 | 241,903.00 | 334 |
| Lotus Sharm Plaza | Standard | 1,320,730.00 | 272,030.00 | 335 |
| Lotus Ismailia Festival | Small | 1,576,398.00 | 316,858.00 | 429 |

**Business Insight**

- **Top-performing store:** Lotus Cairo Festival City ranked first, generating EGP 6.07 million in revenue, EGP 1.36 million in calculated profit, and 1,676 orders.
- **Flagship store performance:** All three flagship stores occupied the top three revenue positions, suggesting that flagship locations are important contributors to overall sales. Further analysis is needed before attributing this result to store type alone.
- **Geographical concentration:** The three highest-revenue stores are located in Greater Cairo, highlighting the importance of this region within the observed store results.
- **Store-level differences:** Revenue and calculated profit varied considerably across the 15 locations. Differences in order volume, customer demand, store size, and local market conditions may warrant further investigation.
- **Profitability comparison:** Revenue alone does not show the full picture. Comparing calculated profit and profit margin by store can help identify locations that generate stronger returns relative to sales.

Overall, Lotus Cairo Festival City was the strongest store by revenue, calculated profit, and order volume in the supplied results. Additional comparisons by store type, size, region, and profit margin could help explain differences in performance.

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
ORDER BY total_revenue DESC
limit 5;
```

**Results**

The table below shows the top five products ranked by total revenue. All monetary values are expressed in Egyptian Pounds (EGP).

| Product | Brand | Units Sold | Revenue (EGP) | Cost (EGP) | Calculated Profit (EGP) |
| --- | --- | ---: | ---: | ---: | ---: |
| HP Laptop 15 | HP | 32 | 393,360.00 | 336,000.00 | 57,360.00 |
| Apple iPad 10th Gen | Apple | 24 | 324,135.00 | 283,200.00 | 40,935.00 |
| Dell Inspiron 15 3000 | Dell | 22 | 319,605.00 | 261,800.00 | 57,805.00 |
| LG 50 OLED TV 4K | LG | 20 | 296,535.00 | 254,000.00 | 42,535.00 |
| Apple Watch Series 9 | Apple | 24 | 295,040.00 | 247,200.00 | 47,840.00 |

**Business Insight**

**Highest revenue:** HP Laptop 15 generated EGP 393,360.00 from 32 units sold, leading the products shown by revenue.

**Highest calculated profit among the products shown:** Dell Inspiron 15 3000 generated EGP 57,805.00 in calculated profit, exceeding the HP laptop despite generating less revenue.

**Electronics contribution:** The leading products shown include laptops, a tablet, a television, and a smartwatch. This indicates that electronics products are important contributors among the highest-revenue items in these results.

**Revenue versus profitability:** The product with the highest revenue does not necessarily generate the highest calculated profit. Both metrics should be considered when evaluating product performance.

**Product and inventory management:** Category, subcategory, brand, stock quantity, and active status can support further analysis of product assortment and inventory decisions.

Overall, the results highlight strong revenue from electronics products and demonstrate why calculated profit should be considered alongside sales revenue when prioritising products.


### 5.7 Customer Analysis

**Business Question:** Which customers generate the highest revenue, and how do their order frequency and average order value compare?

**SQL Query**

```sql
SELECT
    customer_id,
    SUM(total_revenue) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(total_revenue) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM fact_orders_combined
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;
```

**Results**

#### Top 10 Customers by Revenue

| Customer ID | Total Revenue (EGP) | Total Orders | Average Order Value (EGP) |
| --- | ---: | ---: | ---: |
| CUS00787 | 123,695.00 | 4 | 30,923.75 |
| CUS00147 | 118,990.00 | 7 | 16,998.57 |
| CUS01990 | 117,709.00 | 4 | 29,427.25 |
| CUS01473 | 116,614.00 | 7 | 16,659.14 |
| CUS02224 | 114,365.00 | 8 | 14,295.63 |
| CUS00145 | 112,102.00 | 8 | 14,012.75 |
| CUS02600 | 110,790.00 | 3 | 36,930.00 |
| CUS02621 | 110,526.00 | 7 | 15,789.43 |
| CUS00509 | 109,458.00 | 7 | 15,636.86 |
| CUS00240 | 109,322.00 | 11 | 9,938.36 |

**Business Insight**

**Highest revenue:** Customer CUS00787 generated the highest revenue in this result set, at EGP 123,695.00 across 4 orders. 

**Highest average order value:** Customer CUS02600 had the highest average order value, at EGP 36,930.00 across 3 orders.

**Most frequent customer:** Customer CUS00240 placed 11 orders, the highest order count in this table, with an average order value of EGP 9,938.36.

**Customer behavior:** High revenue can come from either frequent purchases or higher-value orders. Customer engagement and retention strategies could be tailored to these different patterns.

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

#### Returns and Refund Summary

| Return Records | Unique Returns | Total Refund Amount (EGP) |
| ---: | ---: | ---: |
| 1,056 | 1,056 | 4,013,190.00 |

**Business Insight**

**Return volume:** The dataset contains 1,056 return records and 1,056 unique returns, indicating no duplicate return records based on the query's uniqueness check.

**Refund value:** The total recorded refund amount is EGP 4,013,190.00.

**Business impact:** Returns and refunds may reduce net sales and profitability. Analysing return reasons, products, stores, and refund methods could help identify opportunities to reduce returns.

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

#### Return Reasons Breakdown

| Return Reason | Return Count | Total Refund Amount (EGP) |
| --- | ---: | ---: |
| Duplicate Order | 197 | 857,443.00 |
| Defective Product | 181 | 518,505.00 |
| Wrong Item Delivered | 175 | 627,019.00 |
| Size Issue | 173 | 617,990.00 |
| Changed Mind | 172 | 739,383.00 |
| Quality Issue | 158 | 652,850.00 |
| **Total** | **1,056** | **4,013,190.00** |

**Business Insight**
- Most frequent return reason: Duplicate Order, with 197 returns and EGP 857,443.00 in refunds.
- Product-related issues: Defective Product and Quality Issue account for 339 returns combined, suggesting an opportunity to investigate product quality and supplier standards.
- Order fulfilment: Wrong Item Delivered accounts for 175 returns, highlighting a potential need to review picking, packing, and dispatch accuracy.
- Changed Mind: This reason accounts for 172 returns and EGP 739,383.00 in refunds.
- Refund impact: Duplicate Order has the highest total refund amount, while Defective Product has the lowest total refund amount among the listed reasons.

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

#### Refund Method Breakdown

| Refund Method | Return Count | Total Refund Amount (EGP) |
| --- | ---: | ---: |
| Credit Card | 181 | 816,640.00 |
| Cash | 180 | 674,267.00 |
| InstaPay | 164 | 673,245.00 |
| Vodafone Cash | 181 | 667,547.00 |
| Fawry | 186 | 609,166.00 |
| Debit Card | 164 | 572,325.00 |
| **Total** | **1,056** | **4,013,190.00** |

**Business Insight**
- Highest refund amount: Credit Card refunds totalled EGP 816,640.00 across 181 returns.
- Most returns by method: Fawry recorded 186 returns, the highest count among the listed methods.
- Lowest refund amount: Debit Card refunds totalled EGP 572,325.00 across 164 returns.
- Digital payment methods: InstaPay and Vodafone Cash together account for 345 returns and EGP 1,340,792.00 in refunds.
- Operational implication: Monitoring refund volumes and amounts by payment method can help the business review refund processing and customer service performance.
  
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

Based on the overall, annual, store, customer, and returns analysis:

- **Total revenue:** EGP 45,351,907.00 across 2022–2024.
- **Total orders:** 12,000.
- **Total cost:** EGP 35,648,150.00.
- **Calculated profit before returns:** EGP 9,703,757.00.
- **Profit margin before returns:** 21.40%.
- **Average order value:** EGP 3,779.33.
- **Highest-revenue year:** 2024, with revenue of EGP 15,581,241.00.
- **Revenue trend:** Revenue declined by 4.83% in 2023 and recovered by 7.33% in 2024.
- **Order trend:** Order volume increased each year, from 3,955 in 2022 to 4,058 in 2024.
- **Highest annual calculated profit:** 2024, at EGP 3,319,471.00.
- **Highest annual profit margin:** 2023, at 21.96%.
- **Store performance:** Lotus Cairo Festival City ranked first in revenue, calculated profit, and order volume, with EGP 6,070,974.00 in revenue and 1,676 orders. The three flagship stores occupied the top three positions by revenue.
- **Customer performance:** Customer CUS00787 generated the highest revenue among the ten customers in the supplied results, at EGP 123,695.00. Customer CUS02600 had the highest average order value in that group, at EGP 36,930.00.
- **Returns and refunds:** The dataset contained 1,056 return records and EGP 4,013,190.00 in recorded refunds.
- **Return reasons:** Duplicate Order was the most frequent reason, with 197 returns and EGP 857,443.00 in refunds.
- **Refund methods:** Credit Card refunds had the highest total amount, at EGP 816,640.00, while Fawry recorded the highest return count by refund method, at 186.

These findings provide an overview of sales performance, store and customer contributions, and recorded returns. Product-level results should be incorporated once the complete product query output has been confirmed.

## 7. Business Recommendations

Based on the findings, the following actions warrant further investigation:

1. **Investigate annual revenue changes:** Examine the causes of the 2023 decline and 2024 recovery by product, store, category, and customer segment.
2. **Monitor profitability:** Evaluate calculated profit and margin alongside revenue when reviewing pricing, discounts, and product costs.
3. **Review store performance:** Investigate why Lotus Cairo Festival City and the other flagship stores lead in revenue. Compare store size, location, order volume, and profit margin before drawing conclusions about the reasons for their performance.
4. **Improve order accuracy:** Investigate the 197 returns recorded as Duplicate Order and the 175 recorded as Wrong Item Delivered. Review ordering processes, picking, packing, and dispatch procedures.
5. **Investigate product quality:** Review the 181 Defective Product returns and 158 Quality Issue returns to identify possible product or supplier issues.
6. **Understand customer behaviour:** Compare high-revenue customers, frequent purchasers, and customers with high average order values to inform customer retention and loyalty initiatives.
7. **Review refund operations:** Monitor refund amounts and counts by refund method to support operational oversight and customer service.
8. **Maintain data quality:** Continue checking missing identifiers, duplicate records, date formats, and table relationships.
9. **Use consistent currency reporting:** Display monetary KPIs in EGP throughout SQL outputs and Power BI dashboards.

These recommendations identify areas for investigation. Further analysis is needed before attributing performance differences to specific causes or implementing major business changes.

## 8. Limitations

- All monetary values are expressed in Egyptian Pounds (EGP).
- Calculated profit is based on revenue minus cost and is measured before returns and refunds.
- Calculated profit should not be interpreted as net profit because the dataset may not include all operating expenses or financial adjustments.
- Store and customer rankings reflect the supplied query results and should not automatically be interpreted as evidence of the causes of performance differences.
- The customer findings describe the supplied top-ten revenue results, not the full customer population.
- Product-level conclusions should be based on the complete, validated product query output.
- Return analysis depends on the completeness and accuracy of the recorded return data.
- Return counts may represent return records rather than distinct orders. A return rate requires a clearly defined numerator and denominator.
- Recorded refund amounts have not been reconciled against sales revenue and calculated profit in this analysis.
- Joining order-level totals to multiple order-detail rows can inflate results unless the data is aggregated at the appropriate level.
- Matching aggregate totals does not prove that every individual record is correct.
- Validation of order ID completeness and uniqueness does not independently validate every field, foreign-key relationship, or business rule.

## 9. Conclusion

This project used SQL to analyse Lotus Retail's sales performance across 2022–2024, extending the analysis to store performance, customer contributions, and returns and refunds.

The results show that revenue recovered in 2024 following a decline in 2023, while order volume increased throughout the period. Store and customer analysis revealed differences in sales contributions, and the returns analysis highlighted duplicate orders and product-related issues as areas for further investigation.

The analysis provides a foundation for interactive Power BI dashboards and evidence-based business recommendations. Further product-level analysis and reconciliation of refunds with sales performance would strengthen the overall assessment of retail profitability.

## 10. Related Project Stages

- [Main Project Overview](../README.md)
- [Excel Power Query - Data Cleaning and Validation](../01_excel_power_query/README.md)
- [MySQL - Database Schema and Relationships](../02_sql_schema/README.md)
- [Power BI - Dashboard and Insights](../04_power_bi/README.md)
