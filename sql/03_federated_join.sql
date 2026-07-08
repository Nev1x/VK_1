-- Federated JOIN: факты лежат в Iceberg/MinIO, справочник лежит в PostgreSQL.
SELECT
    o.order_id,
    o.order_date,
    o.amount,
    o.status,
    c.customer_name,
    c.city
FROM iceberg.demo.orders o
JOIN postgres.public.customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- Простые validation-проверки качества данных.
SELECT
    COUNT(*) AS rows_total,
    COUNT_IF(order_id IS NULL) AS null_order_id,
    COUNT_IF(customer_id IS NULL) AS null_customer_id,
    COUNT_IF(amount IS NULL) AS null_amount
FROM iceberg.demo.orders;

SELECT
    order_id,
    COUNT(*) AS duplicates_count
FROM iceberg.demo.orders
GROUP BY order_id
HAVING COUNT(*) > 1;
