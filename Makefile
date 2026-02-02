DC := docker compose
PYTHON := uv run
UVICORN = $(PYTHON) uvicorn

.PHONY: venv migrations migrate up down up_fone tests ci

venv:
	uv sync
	@echo "✅ Environment is ready."


ci:
	$(PYTHON) ruff format .
	$(PYTHON) ruff check . --fix

migrations:
	PYTHONPATH=. $(PYTHON) alembic revision --autogenerate 

migrate:
	PYTHONPATH=. $(PYTHON) alembic upgrade head

tests:
	PYTHONPATH=. ENV=TEST $(PYTHON) pytest --cov=apps


up:
	docker compose up --build

up_fone:
	docker compose up --build -d

down:
	docker compose up --build down
