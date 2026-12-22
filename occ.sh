#!/bin/bash

set -euo pipefail

docker compose exec --user www-data app php occ "$@"
