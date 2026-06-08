COMPOSE := docker compose
TOOLS := $(COMPOSE) run --rm tools

.PHONY: dev stop test test-watch type-check build preview install npm

dev:
	@$(COMPOSE) up --build app

stop:
	@$(COMPOSE) down

test:
	@$(TOOLS) npm run test

test-watch:
	@$(TOOLS) npm run test:watch

type-check:
	@$(TOOLS) npm run type-check

build:
	@$(TOOLS) npm run build

preview:
	@$(TOOLS) npm run preview -- --host 0.0.0.0

install:
	@$(TOOLS) npm install

npm:
	@$(TOOLS) npm $(ARGS)
