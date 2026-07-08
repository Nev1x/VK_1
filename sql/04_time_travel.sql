-- История snapshot-ов Iceberg-таблицы.
SELECT
    snapshot_id,
    committed_at,
    operation,
    summary
FROM iceberg.demo."orders$snapshots"
ORDER BY committed_at DESC;

-- Пример Time Travel по версии.
-- Замените <SNAPSHOT_ID> на значение snapshot_id из запроса выше и выполните отдельно:
-- Важно: запрос нужно выполнять через Trino, не через PostgreSQL/psql/pgAdmin.
--
-- SELECT *
-- FROM iceberg.demo.orders FOR VERSION AS OF <SNAPSHOT_ID>
-- ORDER BY order_id;

-- Пример Time Travel по времени.
-- Выберите момент после создания нужного snapshot и выполните отдельно:
-- Важно: запрос нужно выполнять через Trino, не через PostgreSQL/psql/pgAdmin.
--
-- SELECT *
-- FROM iceberg.demo.orders FOR TIMESTAMP AS OF TIMESTAMP '2026-07-01 00:00:00 UTC'
-- ORDER BY order_id;
