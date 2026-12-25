.DEFAULT_GOAL := help

.PHONY: help build up down logs shell token

help: ## Show this help
	@bold=; dim=; cyan=; green=; reset=; \
	if [ -t 1 ] && [ -z "$${NO_COLOR:-}" ] && [ "$${TERM:-}" != dumb ]; then \
	  bold=$$(printf '\033[1m'); \
	  dim=$$(printf '\033[2m'); \
	  cyan=$$(printf '\033[36m'); \
	  green=$$(printf '\033[32m'); \
	  reset=$$(printf '\033[0m'); \
	fi; \
	printf '\n%sNotebook container%s\n' "$$bold" "$$reset"; \
	printf '%sDockerized JupyterLab on port 9999%s\n\n' "$$dim" "$$reset"; \
	printf '%sUsage%s\n' "$$bold" "$$reset"; \
	printf '  make %s<target>%s\n\n' "$$cyan" "$$reset"; \
	printf '%sTargets%s\n' "$$bold" "$$reset"; \
	awk -v cyan="$$cyan" -v reset="$$reset" 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / { printf "  %s%-10s%s %s\n", cyan, $$1, reset, $$2 }' $(MAKEFILE_LIST); \
	printf '\n%sExamples%s\n' "$$dim" "$$reset"; \
	printf '  %smake up%s      start JupyterLab in the background\n' "$$green" "$$reset"; \
	printf '  %smake token%s   print the login URL from the logs\n' "$$green" "$$reset"; \
	printf '  %smake down%s    stop the notebook service\n\n' "$$green" "$$reset"

build: ## Build the notebook image
	docker compose build

up: ## Build and start JupyterLab in the background
	docker compose up -d --build

down: ## Stop and remove the notebook service
	docker compose down

logs: ## Follow notebook service logs
	docker compose logs -f notebook

shell: ## Open a shell inside the running container
	docker compose exec notebook bash

token: ## Print notebook logs, including the login token
	docker compose logs notebook
