-- USERS
INSERT INTO users (name, email, country) VALUES
('Ana', 'ana@test.com', 'CO'),
('Luis', 'luis@test.com', 'MX'),
('John', 'john@test.com', 'US');

-- ARTISTS
INSERT INTO artists (name, genre) VALUES
('Bad Bunny', 'Reggaeton'),
('Drake', 'Hip-Hop');

-- TRACKS
INSERT INTO tracks (title, artist_id, duration) VALUES
('Song 1', 1, 200),
('Song 2', 2, 180);

-- PLAYLISTS
INSERT INTO playlists (user_id, name) VALUES
(1, 'Favorites'),
(2, 'Workout'),
(3, 'Chill');

-- STREAMS
INSERT INTO streams (user_id, track_id) VALUES
(1,1),
(2,2),
(3,1);