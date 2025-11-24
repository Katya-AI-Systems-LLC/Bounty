# 🌐 Web Build Guide

## Требования

- Node.js 18+
- Flutter 3.16.0+
- Next.js 13+ (опционально)

## Сборка Flutter Web

```bash
cd apps/bugbounty
flutter build web --release
```

## Сборка Next.js (если используется)

```bash
cd platforms/web
npm install
npm run build
```

## Развертывание

### Vercel
```bash
vercel deploy
```

### Netlify
```bash
netlify deploy --prod
```

### GitHub Pages
```bash
gh-pages -d build/web
```

### AWS Amplify
1. Подключите репозиторий
2. Настройте build settings
3. Deploy

### Firebase Hosting
```bash
firebase deploy --only hosting
```

