Развёртывание POSTGRESS Базы данных через Docker и Docker Compose
==================================================

1️⃣ Установка Docker

1. Обновляем систему и устанавливаем curl:
sudo apt update && sudo apt upgrade -y
sudo apt install curl -y

2. Скачиваем скрипт установки Docker:
curl -fSL https://get.docker.com -o get-docker.sh

3. Запускаем скрипт установки:
sudo sh ./get-docker.sh

⚠️ После запуска может потребоваться подождать, пока установка завершится.

4. Проверяем версию Docker:
docker --version

---

2️⃣ Установка Docker Compose

sudo apt install docker-compose -y

Проверяем версию:
docker-compose --version

---

3️⃣ Разворачивание проекта

1. Клонируем или копируем директорию с вашим docker-compose.yml:
   git clone <репозиторий проекта>
   cd <директория проекта>

2. Запускаем контейнеры в фоновом режиме и собираем их:
   docker-compose up -d --build

3. Проверяем, что контейнеры запущены:
   docker ps

---
