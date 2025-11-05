
-- ---------------------
-- PROBLEMS
-- ---------------------


--1. Retrieve the names of all tracks that have more than 1 billion streams.

SELECT track,
	stream
FROM spotify
WHERE stream > 1000000000;


-- 2. List all albums along with their respective artists.

SELECT DISTINCT album,
	artist
FROM spotify;


-- 3. Get the total number of comments for tracks where `licensed = TRUE`.

SELECT track,
	SUM(comment) AS no_of_comments
FROM spotify
WHERE licensed = 'true'
GROUP BY 1
ORDER BY 2 DESC;

 
-- 4. Find all tracks that belong to the album type `single`.

SELECT DISTINCT track
FROM spotify
WHERE album_type = 'single';


-- 5. Count the total number of tracks by each artist.

SELECT artist,
	COUNT(track) AS total_tracks
FROM spotify
GROUP BY 1
ORDER BY 2 DESC;


-- 6. Calculate the average danceability of tracks in each album.

SELECT album,
	track,
	AVG(danceability) AS avg_dance
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC;


-- 7. Find the top 5 tracks with the highest energy values.

SELECT track,
	energy
FROM spotify
ORDER BY 2 DESC
LIMIT 5;


-- 8. List all tracks along with their views and likes where `official_video = TRUE`.

SELECT track,
	SUM(view) AS total_views,
	SUM(likes) AS total_likes
FROM spotify
WHERE official_video = 'true'
GROUP BY 1
ORDER BY 3 DESC;


-- 9. For each album, calculate the total views of all associated tracks.

SELECT album,
	track,
	SUM(view) AS total_views
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC;


-- 10. Retrieve the track names that have been streamed on Spotify more than YouTube.

WITH cte1
AS
(
SELECT track,
	SUM(CASE WHEN most_playedon = 'Spotify' THEN stream END) AS streamedon_spotify,
	SUM(CASE WHEN most_playedon = 'Youtube' THEN stream END) AS streamedon_youtube
FROM spotify
GROUP BY 1
)
SELECT *
FROM cte1
WHERE streamedon_spotify > streamedon_youtube;


-- 11. Find the top 3 most-viewed tracks for each artist using window functions.

WITH most_viewed
AS
(
SELECT artist,
	track,
	view,
	DENSE_RANK() OVER(PARTITION BY artist ORDER BY view DESC) AS ranking
FROM spotify
)
SELECT artist,
	track,
	view
FROM most_viewed
WHERE ranking <= 3;



-- 12. Write a query to find tracks where the liveness score is above the average.

SELECT track,
	liveness
FROM spotify
WHERE liveness > (SELECT AVG(liveness)
FROM spotify)
ORDER BY 2 DESC;


-- 13. Use a `WITH` clause to calculate the difference between the highest and lowest energy values for tracks in each album.

WITH energy_difference
AS
(
SELECT album,
	MAX(energy) AS highest_energy,
	MIN(energy) AS minimum_energy
FROM spotify
GROUP BY 1
)
SELECT album,
	(highest_energy - minimum_energy) AS energy_diff
FROM energy_difference
ORDER BY 2 DESC;


-- 14. Find tracks where the energy-to-liveness ratio is greater than 1.2.

WITH energy_liveness
AS 
(
SELECT track,
	energy,
	liveness,
	energy/liveness AS ratio
FROM spotify
)
SELECT track,
	energy,
	liveness,
	ratio
FROM energy_liveness
WHERE ratio > 1.2
ORDER BY 4 DESC;


-- 15. Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.

WITH comm_sum
AS
(
SELECT track,
	SUM(likes) AS total_likes,
	COALESCE(LAG(SUM(likes)) OVER(ORDER BY SUM(likes) DESC), 0) AS commulative
FROM spotify
GROUP BY 1
ORDER BY 2 DESC
)
SELECT track,
	total_likes,
	commulative,
	(total_likes + commulative) AS commulative_sum 
FROM comm_sum;









