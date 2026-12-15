#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
test -s .quea/environment/seed.sql || { echo '缺少 seed.sql' >&2; exit 1; }
[[ -f .env.e2e ]] || (umask 077; set -C; echo "QUEA_DB_PASSWORD=$(openssl rand -hex 32)" > .env.e2e)

unset QUEA_DB_PASSWORD
export COMPOSE_PROJECT_NAME="quea-${E2E_RUN_ID:-$(stat -c %i .)}"
export COMPOSE_FILE=docker-compose.yml COMPOSE_ENV_FILES=.env.e2e
docker compose up -d --build --wait
docker exec "$(docker compose ps -q postgres)" psql -X -U quea -d quea -v ON_ERROR_STOP=1 -f /seed.sql
