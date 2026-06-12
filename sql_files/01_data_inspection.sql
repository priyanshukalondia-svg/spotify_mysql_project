-- Spotify Music Analysis using MySQL

CREATE DATABASE spotify_analysis;
USE spotify_analysis;

-- PHASE 1 - Data Inspection

SELECT COUNT(*) AS total_records
FROM spotify_songs;

SELECT COUNT(DISTINCT track_artist) AS total_artists
FROM spotify_songs;

SELECT COUNT(DISTINCT playlist_genre) AS total_genres
FROM spotify_songs;

SELECT DISTINCT playlist_genre
FROM spotify_songs;

SELECT
MIN(track_popularity) AS min_popularity,
MAX(track_popularity) AS max_popularity,
ROUND(AVG(track_popularity),2) AS avg_popularity
FROM spotify_songs;

SELECT
ROUND(AVG(danceability),2),
ROUND(AVG(energy),2),
ROUND(AVG(valence),2),
ROUND(AVG(tempo),2)
FROM spotify_songs;

















































































