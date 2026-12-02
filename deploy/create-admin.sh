#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Использование: bash deploy/create-admin.sh ЛОГИН [ИМЯ]" >&2
  exit 1
fi

read -rs -p 'Пароль первого администратора: ' password
printf '\n' >&2
read -rs -p 'Повторите пароль: ' confirmation
printf '\n' >&2
if [[ $password != "$confirmation" ]]; then
  echo 'Пароли различаются.' >&2
  exit 1
fi

printf '%s\n' "$password" |
  docker compose --env-file .env run --rm -T --no-deps migrate create-admin --login "$1" --name "${2:-Administrator}"
