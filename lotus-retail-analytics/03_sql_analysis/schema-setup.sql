SHOW DATABASES;


use lotus_retail; 


describe fact_returns;

    SELECT
    return_date,
    STR_TO_DATE(return_date, '%d/%m/%Y') AS converted_date
FROM fact_returns
LIMIT 10;

UPDATE fact_returns
SET
    return_date = DATE_FORMAT(
        STR_TO_DATE(return_date, '%d/%m/%Y'),
        '%Y-%m-%d'
    );


ALTER TABLE fact_orders_combined
    CHANGE COLUMN `ï»¿order_id` order_id VARCHAR(30),
    MODIFY COLUMN order_date DATE,
    MODIFY COLUMN date_id INT,
    MODIFY COLUMN customer_id VARCHAR(20),
    MODIFY COLUMN store_id INT,
    MODIFY COLUMN employee_id VARCHAR(20),
    MODIFY COLUMN payment_method VARCHAR(30),
    MODIFY COLUMN order_status VARCHAR(30),
    MODIFY COLUMN total_revenue DECIMAL(12,2),
    MODIFY COLUMN total_cost DECIMAL(12,2);

show TABLES;

ALTER TABLE dim_stores
RENAME COLUMN ï»¿store_id to store_id;


ALTER TABLE fact_orders_combined
ADD PRIMARY KEY (order_id);

DESCRIBE fact_orders_combined;

SELECT return_id, COUNT(*) AS total
FROM fact_returned_merged
GROUP BY return_id
HAVING COUNT(*) > 1;

SELECT `fact_order_details.detail_id`, COUNT(*) AS total
FROM fact_returned_merged
GROUP BY `fact_order_details.detail_id`
HAVING COUNT(*) > 1;


ALTER TABLE fact_returned_merged
MODIFY COLUMN `fact_order_details.detail_id` VARCHAR(30) NOT NULL,
ADD PRIMARY KEY (`fact_order_details.detail_id`);



ALTER TABLE fact_returned_merged
ADD CONSTRAINT fk_returned_details_product
FOREIGN KEY (`fact_order_details.product_id`)
REFERENCES dim_products(product_id);


DESCRIBE fact_orders_combined;


ALTER TABLE fact_orders_combined
ADD CONSTRAINT fk_orders_date
FOREIGN KEY (date_id)
REFERENCES dim_date(date_id);


ALTER TABLE dim_employees
ADD CONSTRAINT fk_employees_store
FOREIGN KEY (store_id)
REFERENCES dim_stores(store_id);

ALTER TABLE fact_orders_combined
ADD CONSTRAINT fk_orders_date
FOREIGN KEY (date_id)
REFERENCES dim_date(date_id);

ALTER TABLE fact_orders_combined
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY (customer_id)
REFERENCES dim_customers(customer_id);

ALTER TABLE fact_orders_combined
ADD CONSTRAINT fk_orders_store
FOREIGN KEY (store_id)
REFERENCES dim_stores(store_id);

ALTER TABLE fact_orders_combined
ADD CONSTRAINT fk_orders_employee
FOREIGN KEY (employee_id)
REFERENCES dim_employees(employee_id);


ALTER TABLE fact_orders_combined
ADD CONSTRAINT fk_orders_employee
FOREIGN KEY (employee_id)
REFERENCES dim_employees(employee_id);



DESCRIBE fact_returned_merged;

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'lotus_retail'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'lotus_retail'
  AND COLUMN_KEY = 'PRI'
ORDER BY TABLE_NAME;


SELECT 'date' AS relationship, COUNT(*) AS unmatched
FROM fact_orders_combined f
LEFT JOIN dim_date d ON f.date_id = d.date_id
WHERE f.date_id IS NOT NULL AND d.date_id IS NULL

UNION ALL

SELECT 'store', COUNT(*)
FROM fact_orders_combined f
LEFT JOIN dim_stores s ON f.store_id = s.store_id
WHERE f.store_id IS NOT NULL AND s.store_id IS NULL

UNION ALL

SELECT 'employee', COUNT(*)
FROM fact_orders_combined f
LEFT JOIN dim_employees e ON f.employee_id = e.employee_id
WHERE f.employee_id IS NOT NULL AND e.employee_id IS NULL;


ALTER TABLE fact_returns
RENAME COLUMN `ï»¿return_id` TO `return_id`;

describe fact_returns;

ALTER TABLE fact_returns
MODIFY COLUMN return_id VARCHAR(20),
MODIFY COLUMN order_id VARCHAR(30),
MODIFY COLUMN return_date DATE,
MODIFY COLUMN return_reason VARCHAR(100),
MODIFY COLUMN return_amount DECIMAL(12,2),
MODIFY COLUMN refund_method VARCHAR(30),
MODIFY COLUMN return_status VARCHAR(30);

ALTER TABLE fact_returns
MODIFY COLUMN return_id VARCHAR(20) NOT NULL,
ADD PRIMARY KEY (return_id);

ALTER TABLE fact_returns
MODIFY COLUMN order_id VARCHAR(30),
ADD CONSTRAINT fk_returns_order
FOREIGN KEY (order_id)
REFERENCES fact_orders_combined(order_id);

DESCRIBE fact_returns;

USE lotus_retail;

DESCRIBE fact_returns;
DESCRIBE fact_orders_combined;





