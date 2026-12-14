-- Seed data. Re-runnable: only inserts the greeting if it isn't there yet.
INSERT INTO hello_world (message)
SELECT 'Hello, world!'
WHERE NOT EXISTS (SELECT 1 FROM hello_world WHERE message = 'Hello, world!');
