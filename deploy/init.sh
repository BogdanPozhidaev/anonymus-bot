#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
umask 077

if [[ -e .env || -L .env || -e secrets || -L secrets ]]; then
  echo 'Обнаружен .env или каталог secrets. Существующая конфигурация сохранена.' >&2
  exit 1
fi

db_password=$(openssl rand -hex 32)
runtime_password=$(openssl rand -hex 32)
redis_password=$(openssl rand -hex 32)
encryption_key=$(openssl rand -base64 32)
api_token=$(openssl rand -hex 32)
bot_token=$(openssl rand -hex 32)

# The private parent directory protects host access. UID 10001 in the
# containers must be able to read each file once Compose bind-mounts it.
mkdir -m 700 secrets
printf '%s\n' "$api_token" > secrets/internal-api-token
printf '%s\n' "$bot_token" > secrets/bot-internal-token
chmod 0444 secrets/internal-api-token secrets/bot-internal-token

(
  set -o noclobber
  cat .env.example > .env
  printf '\nPOSTGRES_PASSWORD=%s\nPOSTGRES_RUNTIME_PASSWORD=%s\nREDIS_PASSWORD=%s\nPII_ENCRYPTION_KEY=%s\n' \
    "$db_password" "$runtime_password" "$redis_password" "$encryption_key" >> .env
)
echo 'Файл .env готов. Укажите TELEGRAM_BOT_TOKEN и сохраните файл.'
