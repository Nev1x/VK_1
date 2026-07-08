# Sprint Backlog

## Sprint 1 — Docker/Trino/MinIO/Postgres/Iceberg

Цель спринта: собрать минимальную локальную платформу mini-Lakehouse, которую можно запустить одной командой.

Задачи:

- Подготовить `docker-compose.yml` для Trino, MinIO и PostgreSQL.
- Настроить MinIO как S3-совместимое хранилище для Iceberg warehouse.
- Создать bucket `warehouse` при старте окружения.
- Настроить Iceberg catalog в Trino через JDBC-каталог в PostgreSQL.
- Настроить PostgreSQL catalog в Trino для federated-запросов.
- Добавить health-check для базовой проверки доступности сервисов.

Критерии приемки:

- `docker compose up -d` стартует все сервисы.
- Trino UI доступен на `http://localhost:8080`.
- MinIO Console доступна на `http://localhost:9001`.
- PostgreSQL доступен на `localhost:5432`.
- Bucket `warehouse` создан автоматически.

## Sprint 2 — SQL/JOIN/validation/README/screenshots

Цель спринта: подготовить демонстрационные SQL-сценарии и документацию для сдачи ДЗ.

Задачи:

- Добавить SQL для создания Iceberg-таблицы.
- Добавить SQL для создания справочника в PostgreSQL.
- Добавить INSERT demo-данных.
- Добавить SELECT с JOIN между Iceberg и PostgreSQL.
- Добавить validation-проверки row count, NULL и duplicates.
- Добавить пример Time Travel для Iceberg.
- Описать запуск и архитектуру в `README.md`.
- Подготовить список обязательных скриншотов.

Критерии приемки:

- SQL-файлы выполняются через Trino CLI.
- Federated JOIN возвращает demo-данные.
- Validation-запросы показывают понятный результат.
- Time Travel пример присутствует и объяснен.
- README написан на русском языке и подходит для проверки преподавателем.

## Later — Airflow/Kafka/ClickHouse

Идеи для будущего развития:

- Добавить Airflow для оркестрации загрузок.
- Добавить Kafka для потокового ingestion.
- Добавить ClickHouse для витрин и быстрых аналитических запросов.
- Добавить dbt или SQLFluff для контроля SQL-качества.

Эти компоненты не входят в текущую версию, потому что они усложняют локальный запуск и не нужны для минимальной сдачи mini-Lakehouse.
