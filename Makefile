DOCKER_COMPOSE = docker/docker-compose.yml

up:
	docker compose -f $(DOCKER_COMPOSE) up -d

down:
	docker compose -f $(DOCKER_COMPOSE) down

build:
	docker compose -f $(DOCKER_COMPOSE) build

logs:
	docker compose -f $(DOCKER_COMPOSE) logs -f web

clean:
        docker compose -f $(COMPOSE_FILE) down -v

.PHONY: up down build logs
