# Quantum Mesh Network - Cross-Platform Mesh Networking System

## Overview

Quantum Mesh Network is a comprehensive, cross-platform mesh networking system with blockchain integration, AI capabilities, and support for multiple platforms and Git hosting systems.

## Features

- 🌐 **Multi-Platform Support**: iOS, macOS, Windows, Linux, Web, UWP, Aurora OS
- 🔗 **Blockchain Bridges**: Polkadot, Ethereum, Cosmos integration
- 🤖 **AI Integration**: MCP, GPT, Generative AI bridges
- 📡 **Mesh Networking**: Quantum mesh protocol with distributed consensus
- 🔐 **Security**: End-to-end encryption, quantum-resistant cryptography
- 🌍 **Multi-Git Support**: GitHub, GitLab, SourceCraft, GitFlic, GitVerse, and more

## Project Structure

```
.
├── ai_quantum_mesh/          # Core quantum mesh implementation
│   ├── core/                 # C++ core library
│   ├── frontend/             # Flutter frontend
│   └── platforms/            # Platform-specific code
├── platforms/                # Native platform implementations
│   ├── ios/                  # iOS native app
│   ├── mac/                  # macOS native app
│   ├── win/                  # Windows native app
│   ├── linux/                # Linux native app
│   ├── web/                  # Web application (Next.js)
│   ├── winuwp/               # Windows UWP app
│   └── aurora/               # Aurora OS app
├── blockchain/               # Blockchain bridges
│   └── bridges/
│       ├── polkadot/         # Polkadot bridge
│       ├── ethereum/         # Ethereum bridge
│       └── cosmos/           # Cosmos bridge
├── ai/                       # AI integrations
│   ├── mcp/                  # MCP bridge
│   ├── gpt/                  # GPT bridge
│   └── gen-ai/               # Generative AI bridge
├── api/                      # API services
│   ├── rest/                 # REST API
│   └── graphql/              # GraphQL API
├── docs/                     # Documentation
│   ├── platforms/            # Platform-specific docs
│   ├── architecture/         # Architecture docs
│   ├── git-systems/          # Git system configs
│   ├── blockchain/           # Blockchain docs
│   └── ai/                   # AI integration docs
├── backlog/                  # Issue tracking
│   └── templates/            # Issue templates
├── scripts/                  # Build and utility scripts
└── .github/                  # GitHub Actions workflows

```

## Quick Start

### Prerequisites

- Git
- Platform-specific build tools (Xcode, Visual Studio, CMake, etc.)
- Node.js 18+ (for web platform)
- Docker (for containerized builds)

### Setup

```bash
# Clone repository
git clone https://github.com/your-org/bounty.git
cd bounty

# Setup Git remotes for multiple hosting services
./scripts/setup_git_remotes.sh

# Build all platforms
./scripts/build_all.sh
```

### Platform-Specific Builds

#### iOS
```bash
cd platforms/ios
pod install
xcodebuild -workspace QuantumMesh.xcworkspace -scheme QuantumMesh
```

#### macOS
```bash
cd platforms/mac
xcodebuild -project QuantumMesh.xcodeproj -scheme QuantumMesh
```

#### Windows
```bash
cd platforms/win
cmake -B build -S .
cmake --build build --config Release
```

#### Linux
```bash
cd platforms/linux
mkdir build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
```

#### Web
```bash
cd platforms/web
npm install
npm run build
```

## Blockchain Bridges

### Polkadot
- Parachain integration
- XCM (Cross-Consensus Messaging)
- Substrate runtime

See [Polkadot Bridge Documentation](blockchain/bridges/polkadot/README.md)

### Ethereum
- EVM compatibility
- Smart contracts
- Layer 2 solutions

See [Ethereum Bridge Documentation](blockchain/bridges/ethereum/README.md)

### Cosmos
- IBC protocol
- Cosmos SDK integration

See [Cosmos Bridge Documentation](blockchain/bridges/cosmos/README.md)

## AI Integration

### MCP (Model Context Protocol)
- Protocol for AI model communication
- Context sharing across mesh

See [MCP Bridge Documentation](ai/mcp/README.md)

### GPT Models
- OpenAI GPT-4 integration
- Network analysis and control

See [GPT Bridge Documentation](ai/gpt/README.md)

### Generative AI
- Code generation
- CODE + VIBE transmission

See [Gen AI Bridge Documentation](ai/gen-ai/README.md)

## API Services

### REST API
- Standard RESTful endpoints
- JWT authentication
- Rate limiting

See [API Documentation](api/README.md)

### GraphQL API
- Flexible query API
- Real-time subscriptions

See [GraphQL Schema](api/graphql/schema.graphql)

## Git Systems Support

Configured for multiple Git hosting services:

- **International**: GitHub, GitLab, Bitbucket
- **Russian/СНГ**: SourceCraft, GitFlic, GitVerse
- **Regional**: Gitee (China), regional GitHub instances

See [Git Systems Documentation](docs/git-systems/README.md)

## Documentation

- [Architecture](ARCHITECTURE.md)
- [Contributing](CONTRIBUTING.md)
- [Deployment](DEPLOYMENT.md)
- [Security](SECURITY.md)
- [Platform Guides](docs/platforms/)

## CI/CD

- **GitHub Actions**: `.github/workflows/build.yml`
- **GitLab CI**: `.gitlab-ci.yml`
- Platform-specific pipelines

## Challenges (Original CTF)

This repository also contains CTF challenges:

- Web SQL challenge
- Binary reverse engineering
- Forensics disk analysis
- Privilege escalation

Run locally:
```bash
docker-compose up --build
```

Access:
- Web challenge: http://localhost:8081/
- Binary files: http://localhost:8082/
- Forensics: http://localhost:8083/artifact.txt
- Scoring: http://localhost:5000/

## License

MIT License - see [LICENSE](LICENSE) file

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## Security

Report security vulnerabilities to: security@quantummesh.org

See [SECURITY.md](SECURITY.md) for details.
