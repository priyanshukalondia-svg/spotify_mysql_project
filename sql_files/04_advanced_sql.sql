-- PHASE 4 - Advanced SQL

-- CTE
WITH genre_avg AS
(
SELECT
playlist_genre,
AVG(track_popularity) avg_popularity
FROM spotify_songs
GROUP BY playlist_genre
)

SELECT *
FROM genre_avg
ORDER BY avg_popularity DESC;

-- top artist per genre
WITH artist_rank AS
(
SELECT
playlist_genre,
track_artist,
AVG(track_popularity) avg_popularity,
RANK() OVER(
PARTITION BY playlist_genre
ORDER BY AVG(track_popularity) DESC
) rnk
FROM spotify_songs
GROUP BY playlist_genre,track_artist
)

SELECT *
FROM artist_rank
WHERE rnk = 1;

SELECT
track_name,
track_artist,
track_popularity,
DENSE_RANK() OVER(
ORDER BY track_popularity DESC
) popularity_rank
FROM spotify_songs;

CREATE VIEW hit_songs AS
SELECT *
FROM spotify_songs
WHERE track_popularity >= 80;

-- top hit songs
SELECT
track_name,
track_artist,
track_popularity
FROM hit_songs
ORDER BY track_popularity DESC;


