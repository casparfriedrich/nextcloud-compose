PGUSER ?= nextcloud
PGPASSWORD ?= nextcloud
PGDATABASE ?= nextcloud

.PHONY: all up down build pull logs app_shell pg_dump pg_restore scan_stuff scan_transfer

all:

up: pull build
	docker compose up --detach

down:
	docker compose down --volumes

build:
	exec docker compose build --pull

pull:
	docker compose pull

logs:
	docker compose logs --follow

app_shell:
	docker compose exec app bash

pg_dump:
	docker compose exec --tty -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_dump --no-password --format=custom ${PGDATABASE} > ${PGDATABASE}.sql

pg_restore: ${PGDATABASE}.sql
	docker compose exec --tty -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_restore --no-password --format=custom --dbname=${PGDATABASE} < ${PGDATABASE}.sql

scan_stuff:
	./occ.sh files_external:scan 43

scan_transfer:
	./occ.sh files_external:scan 44
