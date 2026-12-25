#!/bin/sh
set -e
psql -v ON_ERROR_STOP=1 -U postgres -v pw="$APP_DB_PASSWORD" <<'SQL'
CREATE ROLE appuser LOGIN PASSWORD :'pw';
SQL
