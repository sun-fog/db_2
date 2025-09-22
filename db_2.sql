
-- Альбомы

CREATE TABLE IF NOT EXISTS album (
	id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL,
	year INTEGER NOT NULL,
	CHECK (year > 1900 AND year < 2026)
);


-- Исполнители

CREATE TABLE IF NOT EXISTS performer (
	id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL
);


-- Музыкальные жанры

CREATE TABLE IF NOT EXISTS genre (
	id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL
);


-- Сборники

CREATE TABLE IF NOT EXISTS collection (
	id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL,
	year INTEGER NOT NULL,
	CHECK (year > 1900 AND year < 2026)
);


-- Треки

CREATE TABLE IF NOT EXISTS track (
	track_id SERIAL PRIMARY KEY,
	name VARCHAR(80) NOT NULL,
	duration INTERVAL NOT NULL,
	album_id INTEGER NOT NULL REFERENCES album(id)
);


-- Связь треков и сборников

CREATE TABLE IF NOT EXISTS track_collection (
	id SERIAL PRIMARY KEY,
	track_id INTEGER NOT NULL REFERENCES track(id),
	collection_id INTEGER NOT NULL REFERENCES collection(id)
);


-- Связь альбомов и исполнителей

CREATE TABLE IF NOT EXISTS album_performer (
	id SERIAL PRIMARY KEY,
	album_id INTEGER NOT NULL REFERENCES album(id),
	performer_id INTEGER NOT NULL REFERENCES performer(id)
);


-- Связь исполнителей и жанров

CREATE TABLE IF NOT EXISTS performer_genre (
	id SERIAL PRIMARY KEY,	
	performer_id INTEGER NOT NULL REFERENCES performer(id),
	genre_id INTEGER NOT NULL REFERENCES genre(id)
);





