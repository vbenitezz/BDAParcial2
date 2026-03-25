-- USERS (tabla replicada)
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name TEXT,
    email TEXT,
    country TEXT
);

-- ARTISTS
CREATE TABLE artists (
    id SERIAL PRIMARY KEY,
    name TEXT,
    genre TEXT
);

-- TRACKS
CREATE TABLE tracks (
    id SERIAL PRIMARY KEY,
    title TEXT,
    artist_id INT REFERENCES artists(id),
    duration INT
);

-- PLAYLISTS (PARTICIONADA)
CREATE TABLE playlists (
    id SERIAL,
    user_id INT,
    name TEXT,
    PRIMARY KEY (id, user_id)
) PARTITION BY HASH (user_id);

-- STREAMS
CREATE TABLE streams (
    id SERIAL PRIMARY KEY,
    user_id INT,
    track_id INT,
    played_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE replicator WITH REPLICATION LOGIN PASSWORD 'replica_pass';


