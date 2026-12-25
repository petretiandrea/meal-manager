.PHONY: env dev migrate generate lint test

env:
	@test -f .env || cp .env.example .env

# Avvia db, api e web.
dev: env
	docker compose up --build

# TODO (SBR-118): goose up
migrate:
	@echo "TODO: migrate (SBR-118)"

# TODO (SBR-118, SBR-119): sqlc + client TS da api/openapi.yaml
generate:
	@echo "TODO: generate (SBR-118, SBR-119)"

lint:
	@echo "TODO: lint backend (SBR-118) e frontend (SBR-119)"

test:
	@echo "TODO: test backend (SBR-118) e frontend (SBR-119)"
