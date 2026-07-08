#!/usr/bin/env bash
set -u

TRINO_URL="${TRINO_URL:-http://localhost:8080}"
MINIO_URL="${MINIO_URL:-http://localhost:9000}"
POSTGRES_HOST="${POSTGRES_HOST:-localhost}"
POSTGRES_PORT="${POSTGRES_PORT:-5432}"
POSTGRES_DB="${POSTGRES_DB:-lakehouse}"
POSTGRES_USER="${POSTGRES_USER:-lakehouse}"
POSTGRES_PASSWORD="${POSTGRES_PASSWORD:-lakehouse}"

failures=0

check() {
  local name="$1"
  shift

  if "$@" >/dev/null 2>&1; then
    echo "[OK]   $name"
  else
    echo "[FAIL] $name"
    failures=$((failures + 1))
  fi
}

check "Trino API" curl -fsS "$TRINO_URL/v1/info"
check "MinIO API" curl -fsS "$MINIO_URL/minio/health/live"

if command -v pg_isready >/dev/null 2>&1; then
  check "PostgreSQL" env PGPASSWORD="$POSTGRES_PASSWORD" pg_isready \
    -h "$POSTGRES_HOST" \
    -p "$POSTGRES_PORT" \
    -U "$POSTGRES_USER" \
    -d "$POSTGRES_DB"
else
  check "PostgreSQL" docker compose exec -T postgres pg_isready \
    -U "$POSTGRES_USER" \
    -d "$POSTGRES_DB"
fi

if [ "$failures" -eq 0 ]; then
  echo "Все сервисы доступны."
else
  echo "Найдены ошибки: $failures"
fi

exit "$failures"
