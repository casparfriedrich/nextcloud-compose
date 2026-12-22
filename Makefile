# START_DATE = $(shell date --iso-8601=seconds)

PGUSER ?= nextcloud
PGPASSWORD ?= nextcloud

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

pg_dump:
	# docker compose exec -T -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_dump nextcloud | pv > nextcloud-${START_DATE}.sql
	docker compose exec -T -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_dump -d nextcloud -Fc -f nextcloud.sql

pg_restore:
	docker compose exec -T -e PGUSER=${PGUSER} -e PGPASSWORD=${PGPASSWORD} postgres pg_restore -d nextcloud nextcloud.sql

scan_stuff:
	./occ.sh files_external:scan 43

scan_transfer:
	./occ.sh files_external:scan 44
