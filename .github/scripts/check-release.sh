#!/usr/bin/env bash
set -euo pipefail

bash deploy/init.sh
docker compose config --quiet
docker compose --env-file .env -f infra/docker-compose.yml config --quiet
docker compose config --format json | jq -e 'all(.services[]; has("build") | not)'
if [[ ${1:-} == --pull ]]; then
  docker compose pull
fi
docker compose up -d --wait nginx retention
docker compose exec -T nginx nginx -t
docker compose run --rm -T --no-deps migrate migrate status | grep 'dirty=false'
password=$(openssl rand -hex 32)
printf '%s\n%s\n' "$password" "$password" | bash deploy/create-admin.sh fixture-admin
printf '%s\n' "$password" | python3 .github/scripts/check-release-panel.py
