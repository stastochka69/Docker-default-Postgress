#!/bin/bash

# Настройка переменных
PROJECT_DIR="/Users/stas/Desktop/Pastpanel_docker/postgresql-server"
GITHUB_REPO="https://github.com/stastochka69/Docker-default-Postgress.git"
BRANCH_NAME="main"
COMMIT_MESSAGE="Initial commit: добавлен docker-compose и проект"

# Переходим в директорию проекта
cd "$PROJECT_DIR" || { echo "Директория не найдена"; exit 1; }

# Инициализация Git
git init

# Добавляем все файлы
git add .

# Создаем первый коммит
git commit -m "$COMMIT_MESSAGE"

# Привязываем удалённый репозиторий
git remote add origin "$GITHUB_REPO"

# Переименовываем ветку и пушим
git branch -M "$BRANCH_NAME"
git push -u origin "$BRANCH_NAME"

echo "Проект успешно отправлен на GitHub: $GITHUB_REPO"
