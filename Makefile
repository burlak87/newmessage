.PHONY: build run up down db-reset sqlc lint frontend test smoke

build:
	go build -v ./cmd/app

run:
	go run ./cmd/app

test:
	go test ./...

smoke:
	./scripts/smoke_test.sh

up:
	docker compose up -d

down:
	docker compose down

db-reset:
	docker compose down -v
	docker compose up -d

sqlc:
	sqlc generate

lint:
	golangci-lint run ./...

frontend:
	cd frontend && npm install && npm run dev

.DEFAULT_GOAL := build
