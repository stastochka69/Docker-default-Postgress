#!/bin/bash

# ==============================
# Настройка переменных
# ==============================
PROJECT_DIR="/Users/stas/Desktop/Pastpanel_docker/postgresql-server"
GITHUB_REPO="https://github.com/stastochka69/Docker-default-Postgress.git"
BRANCH_NAME="main"
COMMIT_MESSAGE="Initial commit: добавлен docker-compose и проект"

# ==============================
# Переходим в директорию проекта
# ==============================
cd "$PROJECT_DIR" || { echo "Директория не найдена"; exit 1; }

# ==============================
# Инициализация Git
# ==============================
if [ ! -d ".git" ]; then
    git init
    echo "Git репозиторий инициализирован"
else
    echo "Git репозиторий уже существует"
fi

# ==============================
# Добавляем все файлы
# ==============================
git add .

# ==============================
# Создаем коммит
# ==============================
git commit -m "$COMMIT_MESSAGE" || echo "Нет изменений для коммита"

# ==============================
# Настройка удаленного репозитория
# ==============================
if git remote | grep origin > /dev/null; then
    echo "Remote origin уже существует, обновляем URL"
    git remote set-url origin "$GITHUB_REPO"
else
    echo "Добавляем remote origin"
    git remote add origin "$GITHUB_REPO"
fi

# ==============================
# Переименовываем ветку и пушим
# ==============================
git branch -M "$BRANCH_NAME"
git push -u origin "$BRANCH_NAME"

echo "Проект успешно отправлен на GitHub: $GITHUB_REPO"
