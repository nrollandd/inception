setup:
	./setup.sh
	docker compose -f srcs/docker-compose.yml

up:
	./setup.sh
	docker compose -f srcs/docker-compose.yml up --build

down:
	./setup.sh
	docker compose -f srcs/docker-compose.yml down


.PHONY: setup up down