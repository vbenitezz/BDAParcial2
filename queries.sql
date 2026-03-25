SELECT * FROM users;

-- Consulta con join
SELECT u.name, p.name
FROM users u
JOIN playlists p ON u.id = p.user_id;

-- Consulta filtrada (clave para particionamiento)
SELECT * FROM playlists WHERE user_id = 1;

-- Transacción
BEGIN;

INSERT INTO users (name, email, country)
VALUES ('Test', 'test@test.com', 'CO');
