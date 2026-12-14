DB = a2

# One standard user everywhere: Linux distro packages run postgres
# under a `postgres` OS user; on macOS (Postgres.app/Homebrew) the
# server runs as your own login, so no sudo there.
ifeq ($(shell uname),Darwin)
SU =
else
SU = sudo -u postgres
endif

.PHONY: import export

import: schema.sql seed.sql
	$(SU) dropdb --if-exists --force "$(DB)"
	$(SU) createdb "$(DB)"
	$(SU) psql -X -v ON_ERROR_STOP=1 --single-transaction -d "$(DB)" -f schema.sql -f seed.sql

# Owner names are stripped so no username leaks into the committed files.
# Replace the SQL files only after both dumps and filtering succeed.
export:
	@set -eu; \
	tmp=$$(mktemp -d ./.pg-export.XXXXXX); \
	trap 'rm -rf "$$tmp"' 0; \
	trap 'exit 1' HUP INT TERM; \
	$(SU) pg_dump -s --no-owner --no-privileges "$(DB)" > "$$tmp/schema.raw.sql"; \
	$(SU) pg_dump -a --no-owner --no-privileges --column-inserts "$(DB)" > "$$tmp/seed.raw.sql"; \
	sed 's/ Owner: [^ ;]*//' "$$tmp/schema.raw.sql" > "$$tmp/schema.sql"; \
	sed 's/ Owner: [^ ;]*//' "$$tmp/seed.raw.sql" > "$$tmp/seed.sql"; \
	mv "$$tmp/schema.sql" schema.sql; \
	mv "$$tmp/seed.sql" seed.sql
