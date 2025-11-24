#!/bin/bash
#
# Script to generate README.md from project information
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Generating README.md...${NC}"

# Get project name
read -p "Enter project name (default: Bug Bounty Hunter): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-"Bug Bounty Hunter"}

# Get project description
read -p "Enter project description: " PROJECT_DESCRIPTION

# Get author name
read -p "Enter author name: " AUTHOR_NAME

# Get author email
read -p "Enter author email: " AUTHOR_EMAIL

# Get license
read -p "Enter license (default: MIT): " LICENSE
LICENSE=${LICENSE:-"MIT"}

# Get version
VERSION=$(grep -E "^version:" apps/bugbounty/pubspec.yaml 2>/dev/null | sed 's/version: //' | tr -d ' ' || echo "1.0.0")

# Generate README
cat > README.md << EOF
# $PROJECT_NAME

$PROJECT_DESCRIPTION

## 📋 Table of Contents

- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Development](#development)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- Cross-platform support (iOS, Android, Web, Windows, Linux, macOS)
- Bug bounty management
- OSINT tools integration
- Vulnerability scanning
- Report generation
- Real-time synchronization

## 🚀 Installation

### Prerequisites

- Flutter SDK (3.16.0 or higher)
- Dart SDK (comes with Flutter)
- Git

### Setup

\`\`\`bash
# Clone the repository
git clone https://github.com/your-username/bugbounty-hunter.git
cd bugbounty-hunter

# Install dependencies
cd apps/bugbounty
flutter pub get
cd ../..

# Run the app
flutter run
\`\`\`

## 💻 Usage

[Add usage instructions here]

## 🛠️ Development

### Running Tests

\`\`\`bash
flutter test
\`\`\`

### Building

\`\`\`bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
\`\`\`

## 🤝 Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## 📄 License

This project is licensed under the $LICENSE License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**$AUTHOR_NAME**

- Email: $AUTHOR_EMAIL
- GitHub: [@your-username](https://github.com/your-username)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- All contributors who have helped improve this project

---

**Version:** $VERSION
EOF

echo -e "${GREEN}README.md generated!${NC}"

