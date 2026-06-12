-- PHASE 2 - Data Cleaning

SELECT
SUM(track_name IS NULL) AS track_name_nulls,
SUM(track_artist IS NULL) AS artist_nulls,
SUM(track_popularity IS NULL) AS popularity_nulls
FROM spotify_songs;

SELECT
track_name,
track_artist,
COUNT(*) AS cnt
FROM spotify_songs
GROUP BY track_name, track_artist
HAVING COUNT(*) > 1
ORDER BY cnt DESC;

SELECT *
FROM spotify_songs
WHERE track_popularity < 0
OR track_popularity > 100;

SELECT *
FROM spotify_songs
WHERE duration_ms <= 0;






































