# 🐙 GitHub настройка

## Конфигурация

### .github/workflows/
- `ci.yml` - Continuous Integration
- `cd.yml` - Continuous Deployment
- `build.yml` - Multi-platform builds
- `test.yml` - Testing

### .github/
- `ISSUE_TEMPLATE/` - Шаблоны issues
- `PULL_REQUEST_TEMPLATE.md` - Шаблон PR
- `CODEOWNERS` - Владельцы кода
- `SECURITY.md` - Политика безопасности
- `FUNDING.yml` - Финансирование

## Настройка

```bash
git remote add github https://github.com/username/bugbounty-hunter.git
git push github main
```

## CI/CD

GitHub Actions автоматически:
- Запускает тесты
- Собирает для всех платформ
- Развертывает приложения
- Публикует релизы

