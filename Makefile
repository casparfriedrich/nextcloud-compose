PGUSER ?= nextcloud
PGPASSWORD ?= nextcloud
PGDATABASE ?= nextcloud

.PHONY: all up down build pull logs shell pg_dump scan_stuff scan_transfer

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

shell:
	exec docker compose exec app bash

db_dump:
	docker compose exec -T -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_dump -Fc ${PGDATABASE} > ${PGDATABASE}.sql

db_restore:
	# docker compose exec -T -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres psql < ${PGDATABASE}.sql
	docker compose exec -T -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_restore -Fc < ${PGDATABASE}.sql

scan_stuff:
	./occ.sh files_external:scan 43

scan_transfer:
	./occ.sh files_external:scan 44
