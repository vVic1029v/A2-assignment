# A2 assignment

Self-contained Postgres workflow. Clone, then:

```sh
make          # start local Postgres + load schema.sql + seed.sql
make psql     # open a psql shell
make check    # SELECT * FROM hello_world;
```

Work on the live DB, then persist it back to git:

```sh
make export   # dump DB -> schema.sql + seed.sql
git commit -am "..."
```

`make clean` stops the server and deletes local data (SQL files are kept).
Local Postgres files (`.pgdata/`, `.pgsock/`) are gitignored.
