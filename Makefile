.PHONY: up down build bash install migrate test composer debug-console test-debug

up:
	docker compose up -d

down:
	docker compose down

build:
	docker compose build --no-cache

bash:
	docker compose exec php sh

install:
	docker compose exec php composer install

migrate:
	docker compose exec php bin/console doctrine:migrations:migrate --no-interaction

test:
	docker compose exec php bin/phpunit

composer:
	docker compose exec php composer $(args)

debug-console:
	docker compose exec -e XDEBUG_TRIGGER=1 php bin/console $(args)

test-debug:
	docker compose exec -e XDEBUG_TRIGGER=1 php bin/phpunit $(args)
