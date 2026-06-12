-- PHASE 3 - Exploratory Analysis

-- top 10 songs
SELECT
track_name,
track_artist,
track_popularity
FROM spotify_songs
ORDER BY track_popularity DESC
LIMIT 10;

-- top 10 artist
SELECT
track_artist,
ROUND(AVG(track_popularity),2) avg_popularity
FROM spotify_songs
GROUP BY track_artist
HAVING COUNT(*) >= 5
ORDER BY avg_popularity DESC
LIMIT 10;

-- genre distribution
SELECT
playlist_genre,
COUNT(*) total_tracks
FROM spotify_songs
GROUP BY playlist_genre
ORDER BY total_tracks DESC;

-- most popular genre
SELECT
playlist_genre,
ROUND(AVG(track_popularity),2) avg_popularity
FROM spotify_songs
GROUP BY playlist_genre
ORDER BY avg_popularity DESC;

-- top subgenre
SELECT
playlist_subgenre,
COUNT(*) total_tracks
FROM spotify_songs
GROUP BY playlist_subgenre
ORDER BY total_tracks DESC
LIMIT 15;

-- longest songs
SELECT
track_name,
track_artist,
ROUND(duration_ms/60000,2) duration_minutes
FROM spotify_songs
ORDER BY duration_ms DESC
LIMIT 10;

-- shortest songs
SELECT
track_name,
track_artist,
ROUND(duration_ms/1000,2) duration_seconds
FROM spotify_songs
ORDER BY duration_ms
LIMIT 10;