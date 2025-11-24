# 🚀 Руководство по развертыванию

## Платформы

### iOS
1. Соберите приложение:
```bash
cd platforms/ios
./build.sh
```

2. Загрузите в App Store Connect
3. Заполните метаданные
4. Отправьте на ревью

### macOS
1. Соберите приложение:
```bash
cd platforms/macos
./build.sh
```

2. Загрузите в Mac App Store или распространяйте напрямую

### Windows
1. Соберите приложение:
```powershell
cd platforms/windows
.\build.ps1
```

2. Создайте установщик:
```powershell
makensis installer.nsi
```

3. Загрузите в Microsoft Store или распространяйте напрямую

### Linux
1. Соберите пакеты:
```bash
cd platforms/linux
./build.sh
```

2. Загрузите в репозитории:
- DEB: Upload to Debian/Ubuntu repository
- RPM: Upload to Fedora/RHEL repository
- AppImage: Upload to website
- Snap: Upload to Snap Store
- Flatpak: Upload to Flathub

### Web
1. Соберите приложение:
```bash
cd platforms/web
./build.sh
```

2. Разверните:
- Vercel: `vercel deploy`
- Netlify: `netlify deploy --prod`
- GitHub Pages: `gh-pages -d build/web`
- AWS Amplify: Connect repository
- Firebase: `firebase deploy --only hosting`

### Windows UWP
1. Соберите приложение:
```powershell
cd platforms/winuwp
.\build.ps1
```

2. Загрузите в Microsoft Store

### Aurora OS
1. Соберите приложение:
```bash
cd platforms/aurora
./build.sh
```

2. Загрузите в Aurora Store

## CI/CD

### GitHub Actions
Автоматическое развертывание при push в main branch.

### GitLab CI
Автоматическое развертывание через GitLab CI/CD pipeline.

### Bitbucket Pipelines
Автоматическое развертывание через Bitbucket Pipelines.

## Docker

### Build
```bash
docker build -t bugbounty-hunter .
```

### Run
```bash
docker run -p 3000:3000 bugbounty-hunter
```

## Kubernetes

### Deploy
```bash
kubectl apply -f k8s/
```

## Monitoring

### Health Checks
- `/health` endpoint для проверки состояния
- Metrics endpoint для мониторинга

### Logging
- Centralized logging через ELK stack
- Error tracking через Sentry

