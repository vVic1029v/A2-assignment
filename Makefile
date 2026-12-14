DB = a2

import:
	createdb $(DB) || true
	psql -d $(DB) -f schema.sql
	psql -d $(DB) -f seed.sql

export:
	pg_dump -s $(DB) > schema.sql
	pg_dump -a --column-inserts $(DB) > seed.sql
