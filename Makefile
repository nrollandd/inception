all: up

up:
	./setup.sh
	docker compose -f srcs/docker-compose.yml up --build

down:
	docker compose -f srcs/docker-compose.yml down

clean:
	docker compose -f srcs/docker-compose.yml down -v

fclean:
	sudo rm -rf /home/nrolland/data/wordpress/*
	sudo rm -rf /home/nrolland/data/mariadb/*
	docker compose -f srcs/docker-compose.yml down -v

re: fclean up

.PHONY: up down fclean re clean all