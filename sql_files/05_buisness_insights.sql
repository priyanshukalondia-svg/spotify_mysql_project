-- PHASE 5 - Buisness Insights

-- what makes a hit song?
SELECT
ROUND(AVG(danceability),2) avg_danceability,
ROUND(AVG(energy),2) avg_energy,
ROUND(AVG(valence),2) avg_valence,
ROUND(AVG(tempo),2) avg_tempo
FROM spotify_songs
WHERE track_popularity >= 80;

-- hit songs vs non hit songs
SELECT
CASE
WHEN track_popularity >= 80 THEN 'Hit'
ELSE 'Non-Hit'
END AS song_type,

ROUND(AVG(danceability),2),
ROUND(AVG(energy),2),
ROUND(AVG(valence),2)

FROM spotify_songs

GROUP BY song_type;

-- does dancebility affect popularity?
SELECT
CASE
WHEN danceability < 0.3 THEN 'Low'
WHEN danceability < 0.7 THEN 'Medium'
ELSE 'High'
END AS dance_group,

ROUND(AVG(track_popularity),2) avg_popularity

FROM spotify_songs

GROUP BY dance_group;

-- does energy affect popularity?
SELECT
CASE
WHEN energy < 0.3 THEN 'Low'
WHEN energy < 0.7 THEN 'Medium'
ELSE 'High'
END AS energy_group,

ROUND(AVG(track_popularity),2)

FROM spotify_songs

GROUP BY energy_group;

-- which genre produces most hit songs?
SELECT
playlist_genre,
COUNT(*) total_hits
FROM spotify_songs
WHERE track_popularity >= 80
GROUP BY playlist_genre
ORDER BY total_hits DESC;

-- top playlists by average popularity
SELECT
playlist_name,
ROUND(AVG(track_popularity),2) avg_popularity
FROM spotify_songs
GROUP BY playlist_name
ORDER BY avg_popularity DESC
LIMIT 20;