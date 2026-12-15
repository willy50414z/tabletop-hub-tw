#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
[[ -f .env.e2e ]] || exit 0
export COMPOSE_PROJECT_NAME="quea-${E2E_RUN_ID:-$(stat -c %i .)}"
docker compose --env-file .env.e2e -f docker-compose.yml down -v --rmi local
