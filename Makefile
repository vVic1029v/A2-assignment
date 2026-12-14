DB = a2

# One standard user everywhere: Linux distro packages run postgres
# under a `postgres` OS user; on macOS (Postgres.app/Homebrew) the
# server runs as your own login, so no sudo there.
ifeq ($(shell uname),Darwin)
SU =
else
SU = sudo -u postgres
endif

import:
	$(SU) dropdb --if-exists --force $(DB)
	$(SU) createdb $(DB)
	$(SU) psql -d $(DB) -f schema.sql
	$(SU) psql -d $(DB) -f seed.sql

# Owner names are stripped so no username leaks into the committed files.
export:
	$(SU) pg_dump -s --no-owner --no-privileges $(DB) | sed 's/ Owner: [^ ;]*//' > schema.sql
	$(SU) pg_dump -a --no-owner --no-privileges --column-inserts $(DB) | sed 's/ Owner: [^ ;]*//' > seed.sql
