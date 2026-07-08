# Mini-Lakehouse на Trino, Iceberg, MinIO и PostgreSQL

Учебный GitHub-проект для ДЗ по mini-Lakehouse. Репозиторий поднимает локальное окружение, где Trino выполняет SQL-запросы к Iceberg-таблицам в MinIO и к обычным таблицам PostgreSQL.

Проект специально оставлен минимальным: без Airflow, Kafka и ClickHouse, чтобы запуск был простым и воспроизводимым на локальной машине.

## Архитектура

```mermaid
flowchart LR
    user[Пользователь / Trino CLI] --> trino[Trino]

    trino --> iceberg[Iceberg catalog]
    trino --> pgcat[PostgreSQL catalog]

    iceberg --> jdbc[(PostgreSQL<br/>JDBC catalog metadata)]
    iceberg --> s3[(MinIO<br/>S3 warehouse)]

    pgcat --> pgdata[(PostgreSQL<br/>demo customers)]

    s3 --> files[Iceberg data + metadata files]
```

## Сервисы и порты

| Сервис | Назначение | URL / порт |
| --- | --- | --- |
| Trino | SQL-движок и federated queries | `http://localhost:8080` |
| MinIO API | S3-совместимое хранилище Iceberg warehouse | `http://localhost:9000` |
| MinIO Console | Web UI для bucket и файлов | `http://localhost:9001` |
| PostgreSQL | JDBC-каталог Iceberg и demo-таблица `customers` | `localhost:5432` |

Учебные логины по умолчанию:

| Компонент | Логин | Пароль |
| --- | --- | --- |
| MinIO | `minioadmin` | `minioadmin` |
| PostgreSQL | `lakehouse` | `lakehouse` |

## Структура проекта

```text
docker-compose.yml
README.md
.env.example
trino/catalog/iceberg.properties
trino/catalog/postgres.properties
sql/01_create_tables.sql
sql/02_insert_data.sql
sql/03_federated_join.sql
sql/04_time_travel.sql
healthcheck/check_all.sh
docs/sprint_backlog.md
docs/definition_of_done.md
docs/retrospective.md
screenshots/.gitkeep
```

## Запуск

Скопируйте пример переменных окружения, если хотите менять порты или пароли:

```bash
cp .env.example .env
```

Запустите сервисы:

```bash
docker compose up -d
```

Проверьте контейнеры:

```bash
docker compose ps
```

MinIO bucket `warehouse` создается автоматически контейнером `minio-init`.

## Health-check

Сделайте скрипт исполняемым, если это еще не сделано:

```bash
chmod +x healthcheck/check_all.sh
```

Запустите проверку:

```bash
./healthcheck/check_all.sh
```

Ожидаемый результат:

```text
[OK]   Trino API
[OK]   MinIO API
[OK]   PostgreSQL
Все сервисы доступны.
```

## Выполнение SQL

Все SQL-файлы можно выполнить через Trino CLI внутри контейнера:

```bash
docker compose exec -T trino trino < sql/01_create_tables.sql
docker compose exec -T trino trino < sql/02_insert_data.sql
docker compose exec -T trino trino < sql/03_federated_join.sql
```

Файл `sql/03_federated_join.sql` показывает:

- JOIN между `iceberg.demo.orders` и `postgres.public.customers`;
- проверку общего количества строк;
- проверку NULL в ключевых полях;
- проверку duplicates по `order_id`.

## Time Travel

Time Travel выполняется только через Trino. Не запускайте эти запросы в PostgreSQL, `psql` или pgAdmin: PostgreSQL не понимает синтаксис `FOR VERSION AS OF`.

Сначала посмотрите список Iceberg snapshot-ов:

```bash
docker compose exec -T trino trino < sql/04_time_travel.sql
```

Файл выполнит запрос к `iceberg.demo."orders$snapshots"`. Внутри файла также есть закомментированные примеры с учебным placeholder `<SNAPSHOT_ID>`. Для реального запуска запроса Time Travel:

1. Выполните первый SELECT из `sql/04_time_travel.sql`.
2. Скопируйте нужный `snapshot_id`.
3. Подставьте его вместо `<SNAPSHOT_ID>`.
4. Выполните запрос через Trino:

```bash
docker compose exec -T trino trino --execute "SELECT * FROM iceberg.demo.orders FOR VERSION AS OF <SNAPSHOT_ID> ORDER BY order_id"
```

Также в файле есть пример Time Travel по timestamp:

```bash
docker compose exec -T trino trino --execute "SELECT * FROM iceberg.demo.orders FOR TIMESTAMP AS OF TIMESTAMP '2026-07-01 00:00:00 UTC' ORDER BY order_id"
```

## Какие скриншоты приложить к ДЗ

Скриншоты можно положить в папку `screenshots/`.

Рекомендуемый набор:

- MinIO Console с bucket `warehouse`.
- Trino UI со страницей query или списком выполненных запросов.
- Терминал с успешным выводом `./healthcheck/check_all.sh`.
- Результат `sql/03_federated_join.sql` с JOIN между Iceberg и PostgreSQL.
- Результат запроса к `iceberg.demo."orders$snapshots"` для Time Travel.

## Остановка окружения

Остановить контейнеры:

```bash
docker compose down
```

Остановить контейнеры и удалить локальные volume с данными:

```bash
docker compose down -v
```

## Примечания

- Пароли в `.env.example` учебные и подходят только для локального запуска.
- Настоящие секреты нельзя хранить в репозитории.
- Airflow, Kafka и ClickHouse намеренно не добавлены, чтобы не усложнять сдачу.
