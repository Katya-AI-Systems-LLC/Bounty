.PHONY: help install build test analyze clean run format lint

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install: ## Install dependencies
	flutter pub get

build: ## Build the app
	flutter build apk --release
	flutter build ios --release --no-codesign
	flutter build web --release

test: ## Run tests
	flutter test

analyze: ## Analyze code
	flutter analyze

clean: ## Clean build files
	flutter clean
	rm -rf build/
	rm -rf .dart_tool/

run: ## Run the app
	flutter run

format: ## Format code
	flutter format .

lint: ## Run linter
	flutter analyze

setup-remotes: ## Setup Git remotes
	@if [ -f scripts/setup_git_remotes.sh ]; then \
		chmod +x scripts/setup_git_remotes.sh && \
		./scripts/setup_git_remotes.sh; \
	fi

install-hooks: ## Install Git hooks
	@if [ -f scripts/install_git_hooks.sh ]; then \
		chmod +x scripts/install_git_hooks.sh && \
		./scripts/install_git_hooks.sh; \
	fi

push-all: ## Push to all remotes
	@if [ -f scripts/push_to_all.sh ]; then \
		chmod +x scripts/push_to_all.sh && \
		./scripts/push_to_all.sh; \
	fi

sync-remotes: ## Sync all remotes
	@if [ -f scripts/sync_all_remotes.sh ]; then \
		chmod +x scripts/sync_all_remotes.sh && \
		./scripts/sync_all_remotes.sh; \
	fi

docker-build: ## Build Docker image
	docker build -t bugbounty-hunter .

docker-run: ## Run Docker container
	docker run -it --rm bugbounty-hunter

docker-compose-up: ## Start Docker Compose
	docker-compose up

docker-compose-down: ## Stop Docker Compose
	docker-compose down

docker-compose-test: ## Run tests in Docker
	docker-compose run test

docker-compose-analyze: ## Analyze code in Docker
	docker-compose run analyze

