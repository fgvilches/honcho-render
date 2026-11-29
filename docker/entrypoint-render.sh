#!/bin/sh
# Entrypoint para Render Free: un solo contenedor con migraciones + deriver + API.
# Render inyecta PORT (normalmente 10000); la API de Honcho por defecto usa 8000.
set -e

echo "Running database migrations..."
/app/.venv/bin/python scripts/provision_db.py

echo "Starting deriver..."
/app/.venv/bin/python -m src.deriver &
DERIVER_PID=$!

echo "Starting API on port ${PORT:-10000}..."
exec /app/.venv/bin/fastapi run --host 0.0.0.0 --port "${PORT:-10000}" --workers "${API_WORKERS:-1}" src/main.py
