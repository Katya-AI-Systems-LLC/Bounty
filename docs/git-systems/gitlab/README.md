# 🦊 GitLab настройка

## Конфигурация

### .gitlab-ci.yml
- Stages: build, test, deploy
- Multi-platform builds
- Docker containers
- Artifacts

## Настройка

```bash
git remote add gitlab https://gitlab.com/username/bugbounty-hunter.git
git push gitlab main
```

## CI/CD

GitLab CI автоматически:
- Запускает pipeline
- Собирает для всех платформ
- Развертывает приложения
- Публикует в GitLab Package Registry

