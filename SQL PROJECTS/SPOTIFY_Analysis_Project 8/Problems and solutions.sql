--1. Retrieve the names of all tracks that have more than 1 billion streams.
SELECT track 
FROM spotify 
WHERE stream > 1000000000;

--2. List all albums along with their respective artists.
SELECT DISTINCT album, artist
FROM spotify;

--3. Get the total number of comments for tracks where licensed = TRUE.
SELECT SUM(comments) AS total_comments
FROM spotify
WHERE licensed = TRUE;

--4. Find all tracks that belong to the album type 'single'.
SELECT track
FROM spotify
WHERE album_type = 'single';

--5. Count the total number of tracks by each artist.
SELECT artist, COUNT(*) AS total_tracks
FROM spotify
GROUP BY artist;

--Medium Level

--6. Calculate the average danceability of tracks in each album.
SELECT album, AVG(danceability) AS avg_danceability
FROM spotify
GROUP BY album;

--7. Find the top 5 tracks with the highest energy values.
SELECT track, energy
FROM spotify
ORDER BY energy DESC
LIMIT 5;

--8. List all tracks along with their views and likes where official_video = TRUE.
SELECT track, views, likes
FROM spotify
WHERE official_video = TRUE;

--9. For each album, calculate the total views of all associated tracks.
SELECT album, SUM(views) AS total_views
FROM spotify
GROUP BY album;

--10. Retrieve the track names that have been streamed on Spotify more than on YouTube.

SELECT track
FROM spotify
WHERE stream > views;

--Advance level

--11. Find the top 3 most-viewed tracks for each artist (using window functions).
SELECT artist, track, views
FROM (
    SELECT artist, track, views,
           ROW_NUMBER() OVER (PARTITION BY artist ORDER BY views DESC) AS rn
    FROM spotify
) ranked
WHERE rn <= 3;

--12. Find tracks where the liveness score is above the average.
SELECT track, liveness
FROM spotify
WHERE liveness > (SELECT AVG(liveness) FROM spotify);

--13. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.
WITH energy_limits AS (
    SELECT album,
           MAX(energy) AS max_energy,
           MIN(energy) AS min_energy
    FROM spotify
    GROUP BY album
)
SELECT album,
       max_energy - min_energy AS energy_difference
FROM energy_limits;

--14. Find tracks where the energy-to-liveness ratio is greater than 1.2.
SELECT track, energy, liveness, (energy / liveness) AS ratio
FROM spotify
WHERE (energy / liveness) > 1.2;

--15. Calculate the cumulative sum of likes for tracks ordered by the number of views (window function).
SELECT track, views, likes,
       SUM(likes) OVER (ORDER BY views) AS cumulative_likes
FROM spotify
ORDER BY views;



--End of the spotify program