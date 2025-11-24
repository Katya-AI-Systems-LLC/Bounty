#!/bin/bash
# Скрипт для инициализации git репозитория после распаковки архива
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <git_user_name> <git_user_email>"
    exit 1
fi
GIT_USER_NAME=$1
GIT_USER_EMAIL=$2
git config user.name "$GIT_USER_NAME"
git config user.email "$GIT_USER_EMAIL"
git init
git add .
git commit -m "Initial commit: full bug-bounty pack setup"
echo "Git repository initialized successfully."
