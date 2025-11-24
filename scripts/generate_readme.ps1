# PowerShell script to generate README.md from project information

Write-Host "Generating README.md..." -ForegroundColor Blue

# Get project name
$ProjectName = Read-Host "Enter project name (default: Bug Bounty Hunter)"
if ([string]::IsNullOrWhiteSpace($ProjectName)) {
    $ProjectName = "Bug Bounty Hunter"
}

# Get project description
$ProjectDescription = Read-Host "Enter project description"

# Get author name
$AuthorName = Read-Host "Enter author name"

# Get author email
$AuthorEmail = Read-Host "Enter author email"

# Get license
$License = Read-Host "Enter license (default: MIT)"
if ([string]::IsNullOrWhiteSpace($License)) {
    $License = "MIT"
}

# Get version
$Version = (Select-String -Path "apps/bugbounty/pubspec.yaml" -Pattern "^version:" | ForEach-Object { $_.Line -replace "version:\s+", "" }).Trim()
if ([string]::IsNullOrWhiteSpace($Version)) {
    $Version = "1.0.0"
}

# Generate README
$ReadmeContent = @"
# $ProjectName

$ProjectDescription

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

``````bash
# Clone the repository
git clone https://github.com/your-username/bugbounty-hunter.git
cd bugbounty-hunter

# Install dependencies
cd apps/bugbounty
flutter pub get
cd ../..

# Run the app
flutter run
``````

## 💻 Usage

[Add usage instructions here]

## 🛠️ Development

### Running Tests

``````bash
flutter test
``````

### Building

``````bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
``````

## 🤝 Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## 📄 License

This project is licensed under the $License License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**$AuthorName**

- Email: $AuthorEmail
- GitHub: [@your-username](https://github.com/your-username)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- All contributors who have helped improve this project

---

**Version:** $Version
"@

$ReadmeContent | Out-File "README.md" -Encoding UTF8

Write-Host "README.md generated!" -ForegroundColor Green

