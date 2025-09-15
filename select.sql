-- Задание 2.1
SELECT Track.track_name t, Track.track_duration d FROM Track
GROUP BY t, d
ORDER BY d DESC
LIMIT 1;

-- Задание 2.2
SELECT Track.track_name t FROM Track
WHERE Track.track_duration >= 210;

-- Задание 2.3
SELECT Collections.collection_name c FROM Collections
WHERE Collections.collection_release_year >= 2018 AND Collections.collection_release_year <=2020;

-- Задание 2.4
SELECT Music_artists.artist_name FROM Music_artists
WHERE Music_artists.artist_name NOT LIKE '% %' AND Music_artists.artist_name NOT LIKE '%-%';

-- Задание 2.5
SELECT Track.track_name t FROM Track
WHERE Track.track_name ILIKE 'my %' OR Track.track_name ILIKE '% my' OR Track.track_name ILIKE '% my %' OR Track.track_name ILIKE 'my' 
OR Track.track_name ILIKE 'мой %' OR Track.track_name ILIKE '% мой' OR Track.track_name ILIKE '% мой %' OR Track.track_name ILIKE 'мой';

-- Задание 3.1
SELECT Genres.genre_name g, COUNT(Genre_Music_artist.Music_artistId) c FROM Genre_Music_artist
JOIN Genres ON Genre_Music_artist.GenreId = Genres.GenreId
WHERE Genre_Music_artist.GenreId = Genres.GenreId
GROUP BY g;

-- Задание 3.2
SELECT COUNT(*) c FROM Track
JOIN Albums ON Track.AlbumId = Albums.AlbumId
WHERE Albums.album_release_year = 2019 OR Albums.album_release_year = 2020;

-- Задание 3.3
SELECT Albums.album_name a, AVG(Track.track_duration) avg_d FROM Track
JOIN Albums ON Track.AlbumId = Albums.AlbumId
GROUP BY a;

-- Задание 3.4
SELECT Music_artists.artist_name a /* Получаем имена исполнителей */
FROM Music_artists  /* Из таблицы исполнителей */
WHERE Music_artists.artist_name NOT IN ( /* Где имя исполнителя не входит в вложенную выборку */
    SELECT Music_artists.artist_name a /* Получаем имена исполнителей */
    FROM Music_artists /* Из таблицы исполнителей */
    JOIN Music_artist_Album ON Music_artists.Music_artistId = Music_artist_Album.Music_artistId /* Объединяем с промежуточной таблицей */
    JOIN Albums ON Music_artist_Album.AlbumId = Albums.AlbumId /* Объединяем с таблицей альбомов */
    WHERE Albums.album_release_year = 2020 /* Где год альбома равен 2020 */
);

-- Задание 3.5
SELECT Collections.collection_name 
FROM Collections  
WHERE Collections.CollectionId IN ( 
    SELECT Collections.CollectionId 
    FROM Collections
    JOIN Collection_Track ON Collections.CollectionId = Collection_Track.CollectionId 
    JOIN Track ON Collection_Track.TrackId = Track.TrackId
    JOIN Albums ON Track.AlbumId = Albums.AlbumId
    JOIN Music_artist_album ON Albums.AlbumId = Music_artist_album.AlbumId
    JOIN Music_artists ON Music_artist_album.Music_artistId = Music_artists.Music_artistId
    WHERE Music_artists.artist_name = 'Eminem' 
);