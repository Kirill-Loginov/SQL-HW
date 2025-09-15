INSERT INTO Genres (genre_name)
VALUES
('Rock'),
('Rap'),
('Pop');

INSERT INTO Music_artists (artist_name)
VALUES
('Jay-Z'),
('Eminem'),
('The Rolling Stones'),
('Led Zeppelin'),
('Queen'),
('ABBA');

INSERT INTO Genre_Music_artist (GenreId, Music_artistId)
VALUES
(1, 3),
(1, 4),
(2, 1),
(2, 2),
(3, 5),
(3, 6);

INSERT INTO Albums (album_name, album_release_year)
VALUES
('The Eminem Show', 2002),
('Hackney Diamonds', 2020),
('Voyage', 1989);

INSERT INTO Music_artist_Album (AlbumId, Music_artistId)
VALUES
(1, 2),
(2, 3),
(3, 6);

INSERT INTO Track (track_name, track_duration, AlbumId)
VALUES
('White America', 324, 1),
('Business', 251, 1),
('Angry', 226, 2),
('Get Close', 253, 2),
('Bumblebee', 237, 3),
('Just A Notion', 209, 3),
('My', 150, 3);

INSERT INTO Collections (collection_name, collection_release_year)
VALUES
('Curtain Call: The Hits', 2005),
('Curtain Call 2', 2022),
('Honk', 2019),
('The Complete Collection 1971-2013', 2013),
('ABBA Gold: Greatest Hits', 1992),
('The Essential Collection', 2012);

INSERT INTO Collection_Track (CollectionId, TrackId)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(6, 7);
