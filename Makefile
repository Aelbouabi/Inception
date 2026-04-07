name = inception

all: build

mk:
	@mkdir -p $(HOME)/data/wordpress
	@mkdir -p $(HOME)/data/db

build: mk
	@printf "build ${name}...\n"
	@docker-compose -f ./srcs/docker-compose.yml up -d --build

log: mk
	@printf "make with logs ${name}...\n"
	@docker-compose -f ./srcs/docker-compose.yml up --build

up: mk
	@printf "up ${name}...\n"
	@docker-compose -f ./srcs/docker-compose.yml up -d

down:
	@printf "down ${name}...\n"
	@docker-compose -f ./srcs/docker-compose.yml down -v
	@sudo rm -rf $(HOME)/data

clean: down
	@printf "cleaning ${name}...\n"
	@docker system prune -a

fclean: down
	@printf "clean all docker\n"
	@docker system prune --all --force --volumes
	@docker network prune --force
	@docker volume prune --force

re: clean
	@printf "re build ${name}...\n"
	@docker-compose -f ./srcs/docker-compose.yml up -d --build