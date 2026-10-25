# Excel Power Query - Data Cleaning

## Overview
Cleaned the Lotus Retail dataset using Excel Power Query to improve data quality, consistency, and data type accuracy.

## Tools Used
- Microsoft Excel
- Power Query Editor

## Data Cleaning Steps

| Step | Action | Table / Column |
|---|---|---|
| 1 | Trimmed leading and trailing spaces across columns | All applicable text columns |
| 2 | Removed duplicate rows | `dim_customers` |
| 3 | Handled missing values | `dim_customers`, `fact_orders_combined` |
| 4 | Standardized gender formatting using Capitalize Each Word | `dim_customers.gender` |
| 5 | Converted text-based dates to Date format | Applicable date columns |
| 6 | Converted text-based numbers to numeric data types | Applicable numeric columns |
| 7 | Set appropriate Whole Number and Decimal Number types | IDs, quantities, prices, costs, and revenue fields |
| 8 | Appended 2022–2023 and 2024 order data into one table | `fact_orders_combined` |

## Final Cleaned Tables

### Dimension Tables
- `dim_customers`
- `dim_date`
- `dim_employees`
- `dim_products`
- `dim_stores`

### Fact Tables
- `fact_order_details`
- `fact_orders_combined`
- `fact_return`

## Outcome
- Improved text consistency.
- Standardized gender values.
- Corrected date and numeric data types.
- Removed duplicate customer records.
- Handled missing values appropriately.
- Combined order data from multiple years into `fact_orders_combined`.
- Prepared the dataset for database loading and business analysis.

## Tool
All data cleaning was performed in Microsoft Excel Power Query.
