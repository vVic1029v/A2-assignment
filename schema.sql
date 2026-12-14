DROP TABLE IF EXISTS hello_world;

CREATE TABLE hello_world (
    id SERIAL PRIMARY KEY,
    message TEXT NOT NULL
);
