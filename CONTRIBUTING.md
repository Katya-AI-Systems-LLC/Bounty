# Contributing Guide

Thank you for your interest in contributing to Bug Bounty Hunter!

## Getting Started

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/your-username/bugbounty-hunter.git
   ```
3. Create a branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Setup

1. Install Flutter: https://flutter.dev/docs/get-started/install
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## Code Style

- Follow Dart style guide: https://dart.dev/guides/language/effective-dart/style
- Use `dart format` to format code
- Run `flutter analyze` before committing

## Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

## Pull Request Process

1. Update documentation if needed
2. Add tests for new features
3. Ensure all tests pass
4. Update CHANGELOG.md
5. Create pull request with clear description

## Code Review

- All PRs require review
- Address review comments promptly
- Keep PRs focused and small

## Questions?

Open an issue or contact maintainers.
