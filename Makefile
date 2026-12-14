DB = a2
SU = sudo -u postgres

import:
	$(SU) createdb $(DB) || true
	$(SU) psql -d $(DB) -f schema.sql
	$(SU) psql -d $(DB) -f seed.sql

export:
	$(SU) pg_dump -s $(DB) > schema.sql
	$(SU) pg_dump -a --column-inserts $(DB) > seed.sql
