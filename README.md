## Практическое задание по занятию "Практическое применение Docker"
# Городилов Лев


## Задача 0. Проверка ПО

Проверена система Ubuntu 20.04.6 LTS. Установлен Docker 28.1.1 и Docker Compose v2.35.1. Устаревший docker-compose не установлен.

## Задача 1. Создание Dockerfile

Создан Dockerfile.python на основе python:3.12-slim. Использована multistage-сборка из двух этапов: builder и production. Добавлена инструкция COPY . . и команда CMD для запуска FastAPI-приложения.

Создан файл .dockerignore для исключения ненужных файлов из контекста сборки.

## Задача 3. Docker Compose и MySQL

Создан compose.yaml с подключением proxy.yaml через директиву include.

Настроены сервисы web и db, bridge-сеть backend и фиксированные IP-адреса:
- web — 172.20.0.5;
- db — 172.20.0.10.

Для настройки MySQL используются переменные окружения из .env.

Проверена работа приложения командой:

`curl -L http://127.0.0.1:8090`

Приложение успешно вернуло время запроса и IP-адрес.

Подключение к MySQL проверено. База virtd и таблица requests существуют. Запрос SELECT * FROM requests LIMIT 10; выполнен успешно.

### Скриншот выполнения SQL-запроса

![SQL-запрос к базе данных MySQL](222.png)

После проверки проект остановлен командой docker compose down.

## Terraform, Dive и Docker Save

Скачан образ hashicorp/terraform:latest.

Образ сохранён командой:

`docker save hashicorp/terraform:latest -o terraform-image.tar`

С помощью Dive просмотрены слои Docker-образа и найден файл /bin/terraform.

Бинарный файл скопирован на локальную машину. Проверка показала версию Terraform v1.17.3.

### Скриншот работы с Dive

![Просмотр слоёв образа Terraform в Dive](111.png)

## Результат

В GitHub Fork добавлены пять требуемых файлов:
- Dockerfile.python
- compose.yaml
- .gitignore
- .dockerignore
- deploy.sh

Репозиторий: https://github.com/lososfoul/shvirtd-example-python

Задачи 2, 4 и 5 не выполнялись.
