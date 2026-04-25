# Go Project Template Makefile

.PHONY: help build run clean db-start db-stop db-up db-down db-new db-reset

# Default target
help:
	@echo "Available commands:"
	@echo "  build     - Build the application"
	@echo "  run       - Run the application"
	@echo "  clean     - Clean build artifacts"
	@echo "  db-start  - Start Supabase local development"
	@echo "  db-stop   - Stop Supabase local development"
	@echo "  db-up     - Run database migrations"
	@echo "  db-down   - Rollback database migrations"
	@echo "  db-new    - Create new database migration"
	@echo "  db-reset  - Reset database (stop, start, migrate)"

# Application commands
build:
	go build -o todo-api cmd/main.go

run:
	go run cmd/main.go

clean:
	rm -f todo-api

# Database commands
db-start:
	@echo "Starting Supabase local development..."
	supabase start

db-stop:
	@echo "Stopping Supabase local development..."
	supabase stop

db-up:
	@echo "Running database migrations..."
	supabase migration up

db-down:
	@echo "Rolling back database migrations..."
	supabase migration down

db-new:
	@echo "Creating new database migration..."
	supabase migration new

db-reset:
	@echo "Resetting database..."
	@$(MAKE) db-stop
	@$(MAKE) db-start
	@$(MAKE) db-up