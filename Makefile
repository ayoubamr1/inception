all: build

build:
	mkdir -p /home/sigfault0x00/data/mariadb
	mkdir -p /home/sigfault0x00/data/wordpress
	docker compose -f ./srcs/compose.yaml up -d --build

start:
	docker compose -f ./srcs/compose.yaml up -d

stop:
	docker compose -f ./srcs/compose.yaml down

clean: stop
	docker system prune -af

dbclean:
	rm -rf /home/sigfault0x00/data/wordpress/*
	rm -rf /home/sigfault0x00/data/mariadb/*