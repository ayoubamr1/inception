all: build

build:
	mkdir -p /home/ayameur/data/mariadb
	mkdir -p /home/ayameur/data/wordpress
	docker compose -f ./srcs/compose.yaml up -d --build 

start:
	docker compose -f ./srcs/compose.yaml up -d

stop:
	docker compose -f ./srcs/compose.yaml down

clean: stop
	docker system prune -af

dbclean:
	rm -rf /home/ayameur/data/wordpress/*
	rm -rf /home/ayameur/data/mariadb/*