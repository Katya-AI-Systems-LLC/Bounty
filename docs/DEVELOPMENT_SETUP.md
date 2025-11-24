# Development Setup Guide

This guide will help you set up the development environment for the Bug Bounty Hunter project.

## Prerequisites

### Required

- **Flutter SDK** (3.16.0 or higher)
  - Download from: https://flutter.dev/docs/get-started/install
  - Verify installation: `flutter doctor`

- **Dart SDK** (comes with Flutter)
  - Verify: `dart --version`

- **Git**
  - Download from: https://git-scm.com/downloads
  - Verify: `git --version`

### Optional

- **Docker** - For containerized development
- **Make** - For using Makefile commands
- **VS Code** or **IntelliJ IDEA** - Recommended IDEs

## Installation Steps

### 1. Clone the Repository

```bash
git clone https://github.com/username/bugbounty-hunter.git
cd bugbounty-hunter
```

### 2. Check Dependencies

**Linux/macOS:**
```bash
chmod +x scripts/check_dependencies.sh
./scripts/check_dependencies.sh
```

**Windows:**
```powershell
.\scripts\check_dependencies.ps1
```

### 3. Install Flutter Dependencies

```bash
cd apps/bugbounty
flutter pub get
cd ../..
```

### 4. Setup Git Remotes

**Linux/macOS:**
```bash
chmod +x scripts/setup_git_remotes.sh
./scripts/setup_git_remotes.sh
```

**Windows:**
```powershell
.\scripts\setup_git_remotes.ps1
```

### 5. Install Git Hooks

**Linux/macOS:**
```bash
chmod +x scripts/install_git_hooks.sh
./scripts/install_git_hooks.sh
```

**Windows:**
```powershell
.\scripts\install_git_hooks.ps1
```

### 6. Validate Project

**Linux/macOS:**
```bash
chmod +x scripts/validate_project.sh
./scripts/validate_project.sh
```

**Windows:**
```powershell
.\scripts\validate_project.ps1
```

## IDE Setup

### VS Code

1. Install recommended extensions (prompted automatically)
2. Open the project folder
3. VS Code will detect Flutter and Dart

### IntelliJ IDEA / Android Studio

1. Install Flutter and Dart plugins
2. Open the project
3. Configure Flutter SDK path

## Running the App

### Development Mode

```bash
cd apps/bugbounty
flutter run
```

### Build for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## Using Makefile

If you have Make installed:

```bash
make help          # Show all available commands
make install       # Install dependencies
make build         # Build the app
make test          # Run tests
make analyze       # Analyze code
make clean         # Clean build files
make run           # Run the app
```

## Using Docker

### Build Image

```bash
docker build -t bugbounty-hunter .
```

### Run Container

```bash
docker run -it --rm bugbounty-hunter
```

### Using Docker Compose

```bash
docker-compose up
```

## Troubleshooting

### Flutter Doctor Issues

Run `flutter doctor` to identify issues and follow the suggestions.

### Dependency Issues

```bash
cd apps/bugbounty
flutter clean
flutter pub get
```

### Git Issues

Check Git configuration:
```bash
git config --list
```

### Permission Issues (Linux/macOS)

Make scripts executable:
```bash
chmod +x scripts/*.sh
```

## Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Git Documentation](https://git-scm.com/doc)
- [Project Documentation](docs/)

