-- games table
CREATE TABLE IF NOT EXISTS games (
    game_id SERIAL PRIMARY KEY,
    title VARCHAR NOT NULL,
    release_date DATE,
    team VARCHAR,
    rating FLOAT,
    times_listed INTEGER,
    number_of_reviews INTEGER,
    genres VARCHAR,
    plays INTEGER,
    playing INTEGER,
    backlogs INTEGER,
    wishlist INTEGER
);

-- vgsales table
CREATE TABLE IF NOT EXISTS vgsales (
    sale_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    platform VARCHAR NOT NULL,
    year INTEGER,
    genre VARCHAR,
    publisher VARCHAR,
    na_sales FLOAT,
    eu_sales FLOAT,
    jp_sales FLOAT,
    other_sales FLOAT,
    global_sales FLOAT
);

-----------------------------------------------------------------------------
SELECT title, rating
FROM games
WHERE rating IS NOT NULL
ORDER BY rating DESC
LIMIT 10;
-----------------------------------------------------------------------------------------
SELECT team, AVG(rating) AS avg_rating, COUNT(*) as num_games
FROM games
WHERE team IS NOT NULL
GROUP BY team
HAVING COUNT(*) > 2
ORDER BY avg_rating DESC
LIMIT 10;
--------------------------------------------------------------------------------------

SELECT genres, COUNT(*) as count
FROM games
WHERE genres IS NOT NULL
GROUP BY genres
ORDER BY count DESC;
----------------------------------------------------------------------------------------
SELECT title, backlogs, wishlist,
  CASE WHEN wishlist>0 THEN backlogs::FLOAT/wishlist ELSE NULL END as backlog_wishlist_ratio
FROM games
WHERE wishlist > 0
ORDER BY backlog_wishlist_ratio DESC
LIMIT 10;

-----------------------------------------------------------------------------------------

SELECT EXTRACT(YEAR FROM release_date) AS year, COUNT(*) as num_games
FROM games
WHERE release_date IS NOT NULL
GROUP BY year
ORDER BY year;

--------------------------------------------------------------------------------------------------

SELECT FLOOR(rating*2)/2 as rating_bucket, COUNT(*) FROM games
WHERE rating IS NOT NULL
GROUP BY rating_bucket
ORDER BY rating_bucket;

-----------------------------------------------------------------------------------------------------

SELECT title, wishlist
FROM games
WHERE wishlist IS NOT NULL
ORDER BY wishlist DESC
LIMIT 10;

----------------------------------------------------------------------------------------------------

SELECT team, COUNT(*) as total_games, AVG(rating) as avg_rating
FROM games
WHERE team IS NOT NULL
GROUP BY team
ORDER BY total_games DESC
LIMIT 10;

----------------------------------------------------------------------------------------------------------
SELECT platform, SUM(global_sales) as total_global_sales
FROM vgsales
GROUP BY platform
ORDER BY total_global_sales DESC
LIMIT 10;

----------------------------------------------------------------------------------------------------------

 SELECT name, global_sales
FROM vgsales
ORDER BY global_sales DESC
LIMIT 10;

----------------------------------------------------------------------------------------------------------


SELECT 
    g.title,
    v.platform,
    g.rating,
    g.plays,
    g.backlogs,
    g.wishlist
FROM games g
JOIN vgsales v ON LOWER(g.title) = LOWER(v.name)
-- Add GROUP BY or DISTINCT as needed, since many games have multiple platform records.
;









