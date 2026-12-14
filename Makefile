# A2-assignment — self-contained Postgres workflow.
#
#   make          same as `make import`: start local Postgres (data dir
#               .pgdata/, no root needed) and load schema.sql + seed.sql.
#   make import   load schema.sql + seed.sql into the local database.
#   make export   dump the live database back to schema.sql + seed.sql,
#                 then `git commit` the result.
#
# Requires: postgres binaries (initdb, pg_ctl, psql, pg_dump, createdb).

DB     := a2
SCHEMA := schema.sql
SEED   := seed.sql
PGDATA := $(CURDIR)/.pgdata
PGSOCK := $(CURDIR)/.pgsock
PGLOG  := $(CURDIR)/.pgdata.log
PORT   := 5433
PGUSER := $(shell id -un)

PSQL      := psql -h $(PGSOCK) -p $(PORT) -d $(DB) -v ON_ERROR_STOP=1
PG_CTL    := pg_ctl -D $(PGDATA) -l $(PGLOG) -o "-k $(PGSOCK) -p $(PORT) -c listen_addresses=''"

.PHONY: all import export start stop restart psql check clean

all: import

# Start the server (initdb on first run), create the DB, load the files.
import: start
	@if [ ! -f "$(SCHEMA)" ]; then echo "missing $(SCHEMA)"; exit 1; fi
	@if [ ! -f "$(SEED)" ]; then echo "missing $(SEED)"; exit 1; fi
	createdb -h $(PGSOCK) -p $(PORT) $(DB) 2>/dev/null || true
	$(PSQL) -q -f $(SCHEMA)
	$(PSQL) -q -f $(SEED)
	@echo "== import done =="
	@$(MAKE) -s check

# Dump the live DB back into the tracked files so you can `git commit`.
export: start
	createdb -h $(PGSOCK) -p $(PORT) $(DB) 2>/dev/null || true
	pg_dump -h $(PGSOCK) -p $(PORT) --schema-only --no-owner --no-privileges $(DB) > $(SCHEMA).tmp
	printf -- '-- Schema for $(DB) (`make export`).\n\n' > $(SCHEMA)
	cat $(SCHEMA).tmp >> $(SCHEMA)
	rm -f $(SCHEMA).tmp
	pg_dump -h $(PGSOCK) -p $(PORT) --data-only --no-owner --no-privileges --column-inserts $(DB) > $(SEED).tmp
	printf -- '-- Seed data for $(DB) (`make export`).\n\n' > $(SEED)
	cat $(SEED).tmp >> $(SEED)
	rm -f $(SEED).tmp
	@echo "== export done: $(SCHEMA) + $(SEED) updated =="

# Init + start the local server if it isn't running.
start:
	@mkdir -p $(PGSOCK)
	@if [ ! -f "$(PGDATA)/PG_VERSION" ]; then \
		echo "initdb $(PGDATA)"; \
		initdb -D $(PGDATA) -U $(PGUSER) --auth=trust >/dev/null; \
	fi
	@if ! pg_isready -h $(PGSOCK) -p $(PORT) >/dev/null 2>&1; then \
		echo "starting postgres (socket $(PGSOCK), port $(PORT))"; \
		$(PG_CTL) start; \
	else \
		echo "postgres already running"; \
	fi

stop:
	@$(PG_CTL) stop || true

restart: stop start

# Open a psql shell on the local DB.
psql: start
	@createdb -h $(PGSOCK) -p $(PORT) $(DB) 2>/dev/null || true
	$(PSQL)

# Prove it works.
check:
	@$(PSQL) -c "SELECT * FROM hello_world;"

# Stop the server and delete local data (tracked SQL files are kept).
clean: stop
	rm -rf $(PGDATA) $(PGSOCK) $(PGLOG)
