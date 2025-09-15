CREATE TABLE IF NOT EXISTS Genres (
GenreId SERIAL PRIMARY KEY,
genre_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Music_artists (
Music_artistId SERIAL PRIMARY KEY,
artist_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Genre_Music_artist (
Music_artistId INTEGER REFERENCES Music_artists,
GenreId INTEGER REFERENCES Genres,
PRIMARY KEY (GenreId, Music_artistId)
);

CREATE TABLE IF NOT EXISTS Albums (
AlbumId SERIAL PRIMARY KEY,
album_name VARCHAR(60) NOT NULL UNIQUE,
album_release_year SMALLINT CHECK (album_release_year >= 1948)
);

CREATE TABLE IF NOT EXISTS Music_artist_Album (
Music_artistId INTEGER REFERENCES Music_artists,
AlbumId INTEGER REFERENCES Albums,
PRIMARY KEY (Music_artistId, AlbumId)
);

CREATE TABLE IF NOT EXISTS Track (
TrackId SERIAL PRIMARY KEY,
track_name VARCHAR(60) NOT NULL,
track_duration SMALLINT CHECK (track_duration > 0),
AlbumId INTEGER REFERENCES Albums(AlbumId) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Collections (
CollectionId SERIAL PRIMARY KEY,
collection_name VARCHAR(60) NOT NULL,
collection_release_year SMALLINT CHECK (collection_release_year >= 1501)
);

CREATE TABLE IF NOT EXISTS Collection_Track (
CollectionId INTEGER REFERENCES Collections,
TrackId INTEGER REFERENCES Track,
PRIMARY KEY (CollectionId, TrackId)
);


