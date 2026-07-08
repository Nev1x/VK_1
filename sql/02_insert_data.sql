-- Демо-данные в PostgreSQL.
DELETE FROM postgres.public.customers;

INSERT INTO postgres.public.customers (customer_id, customer_name, city) VALUES
    (1, 'Анна Иванова', 'Москва'),
    (2, 'Петр Смирнов', 'Санкт-Петербург'),
    (3, 'Мария Орлова', 'Казань');

-- Демо-данные в Iceberg. Повторный запуск файла добавит новый snapshot.
DELETE FROM iceberg.demo.orders;

INSERT INTO iceberg.demo.orders (order_id, customer_id, order_date, amount, status) VALUES
    (1001, 1, DATE '2026-07-01', DECIMAL '1250.50', 'paid'),
    (1002, 2, DATE '2026-07-02', DECIMAL '870.00', 'paid'),
    (1003, 1, DATE '2026-07-03', DECIMAL '430.25', 'new'),
    (1004, 3, DATE '2026-07-04', DECIMAL '1999.99', 'paid');
