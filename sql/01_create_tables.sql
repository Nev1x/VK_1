-- Создание схемы и таблицы Iceberg для фактов заказов.
CREATE SCHEMA IF NOT EXISTS iceberg.demo;

CREATE TABLE IF NOT EXISTS iceberg.demo.orders (
    order_id BIGINT,
    customer_id BIGINT,
    order_date DATE,
    amount DECIMAL(10, 2),
    status VARCHAR
)
WITH (
    format = 'PARQUET'
);

-- Таблица-справочник в PostgreSQL для federated JOIN.
CREATE TABLE IF NOT EXISTS postgres.public.customers (
    customer_id BIGINT,
    customer_name VARCHAR,
    city VARCHAR
);
