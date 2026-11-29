.PHONY: help setup up down data run test lint format clean

PYTHON ?= python3
VENV   ?= .venv
BIN     = $(VENV)/bin

help:  ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

setup:  ## Create venv, install deps and pre-commit hooks
	$(PYTHON) -m venv $(VENV)
	$(BIN)/pip install --upgrade pip
	$(BIN)/pip install -e ".[dev]"
	$(BIN)/pre-commit install

up:  ## Start local infrastructure
	docker compose -f infra/docker-compose.yml up -d

down:  ## Stop local infrastructure
	docker compose -f infra/docker-compose.yml down

data:  ## Download datasets into data/raw (override per project)
	@echo "Define dataset download steps for this project"

run:  ## Run the pipeline end to end
	$(BIN)/python -m de_project.main

test:  ## Run tests
	$(BIN)/pytest

lint:  ## Lint and check formatting
	$(BIN)/ruff check .
	$(BIN)/ruff format --check .

format:  ## Auto-format code
	$(BIN)/ruff check --fix .
	$(BIN)/ruff format .

clean:  ## Remove caches and build artifacts
	rm -rf .pytest_cache .ruff_cache build dist *.egg-info
	find . -type d -name __pycache__ -prune -exec rm -rf {} +
