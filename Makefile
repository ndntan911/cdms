# Load variables from .env
ifneq (,$(wildcard .env))
    include .env
    export
endif

APP_NAME := cdms
MIGRATIONS_DIR := internal/db/migrations

.PHONY: help
help:
	@echo "Available commands:"
	@echo "  make db-create name=xxx   Create new migration"
	@echo "  make db-up                Run all migrations"
	@echo "  make db-down              Rollback last migration"
	@echo "  make db-status            Show migration status"
	@echo "  make db-reset             Reset database"
	@echo "  make sqlc                 Generate sqlc code"
	@echo "  make generate             Generate code"
	@echo "  make run                  Run application"
	@echo "  make build                Build application"
	@echo "  make test                 Run tests"


.PHONY: db-create
db-create:
	@if [ -z "$(name)" ]; then \
		echo "Usage: make db-create name=create_products"; \
		exit 1; \
	fi
	goose -dir $(MIGRATIONS_DIR) create $(name) sql


.PHONY: db-up
db-up:
	goose -dir $(MIGRATIONS_DIR) postgres "$(DATABASE_URL)" up


.PHONY: db-down
db-down:
	goose -dir $(MIGRATIONS_DIR) postgres "$(DATABASE_URL)" down


.PHONY: db-status
db-status:
	goose -dir $(MIGRATIONS_DIR) postgres "$(DATABASE_URL)" status


.PHONY: db-reset
db-reset:
	goose -dir $(MIGRATIONS_DIR) postgres "$(DATABASE_URL)" reset


.PHONY: sqlc
sqlc:
	sqlc generate


.PHONY: generate
generate:
	sqlc generate


.PHONY: run
run:
	go run ./cmd/main.go


.PHONY: build
build:
	go build -o bin/$(APP_NAME) ./cmd/main.go


.PHONY: test
test:
	go test ./...


.PHONY: tidy
tidy:
	go mod tidy