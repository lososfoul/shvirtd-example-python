#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

if ! command -v docker >/dev/null 2>&1; then
    echo "Docker не установлен"
    exit 1
fi

docker compose up -d --build

echo "Проект успешно запущен"
docker compose ps
