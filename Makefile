.PHONY: install run test lint

install:
	cd backend && poetry install
	cd frontend && npm install

run:
	cd backend && poetry run uvicorn app.main:app --reload --port 8000 &
	cd frontend && npm run dev

test:
	cd backend && poetry run pytest -v

lint:
	cd backend && poetry run ruff check .