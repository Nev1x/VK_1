# Definition of Done

Проект считается готовым к сдаче, если выполнены все пункты:

- Сервисы Trino, MinIO и PostgreSQL стартуют командой `docker compose up -d`.
- Iceberg использует JDBC-каталог в PostgreSQL.
- MinIO используется как S3-хранилище для Iceberg warehouse.
- Bucket `warehouse` создается автоматически.
- Trino catalog `iceberg` подключен и доступен.
- Trino catalog `postgres` подключен и доступен.
- `healthcheck/check_all.sh` завершается успешно и показывает зеленые статусы `[OK]`.
- SQL для создания таблиц выполняется без ошибок.
- SQL для вставки demo-данных выполняется без ошибок.
- Есть SELECT с JOIN между Iceberg и PostgreSQL.
- Есть validation-проверки row count, NULL и duplicates.
- Есть пример Time Travel для Iceberg.
- README готов и написан на русском языке.
- В README описаны архитектура, сервисы, порты, запуск, health-check, SQL и скриншоты.
- В репозитории нет настоящих секретов, токенов и персональных ключей.
- `.env.example` содержит только учебные значения для локального запуска.
