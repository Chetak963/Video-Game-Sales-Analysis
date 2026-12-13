USE VideoGameSalesDB;
GO

-- Dataset overview
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT title) AS unique_titles,
    COUNT(DISTINCT console) AS unique_platforms,
    COUNT(DISTINCT genre) AS unique_genres,
    COUNT(DISTINCT publisher) AS unique_publishers
FROM dbo.video_game_sales;

-- SQL Query 1 — Top 10 best-selling games
SELECT TOP 10
    title,
    console,
    genre,
    publisher,
    ROUND(total_sales, 2) AS total_sales
FROM dbo.video_game_sales
ORDER BY total_sales DESC;

-- SQL Query 2 — Total sales by genre
SELECT
    genre,
    COUNT(*) AS total_records,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(AVG(total_sales), 3) AS avg_sales
FROM dbo.video_game_sales
GROUP BY genre
ORDER BY total_sales DESC;

-- SQL Query 3 — Publisher performance
SELECT TOP 15
    publisher,
    COUNT(*) AS total_records,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(AVG(total_sales), 3) AS avg_sales
FROM dbo.video_game_sales
GROUP BY publisher
ORDER BY total_sales DESC;

-- SQL Query 4 — Platform performance
SELECT TOP 15
    console,
    COUNT(*) AS total_records,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(AVG(total_sales), 3) AS avg_sales
FROM dbo.video_game_sales
GROUP BY console
ORDER BY total_sales DESC;

-- SQL Query 5 — Regional sales performance
SELECT
    ROUND(SUM(na_sales), 2) AS North_America,
    ROUND(SUM(jp_sales), 2) AS Japan,
    ROUND(SUM(pal_sales), 2) AS PAL,
    ROUND(SUM(other_sales), 2) AS Other
FROM dbo.video_game_sales;

-- SQL Query 6 — Genre performance across regions
SELECT
    genre,
    ROUND(SUM(na_sales), 2) AS North_America,
    ROUND(SUM(jp_sales), 2) AS Japan,
    ROUND(SUM(pal_sales), 2) AS PAL,
    ROUND(SUM(other_sales), 2) AS Other
FROM dbo.video_game_sales
GROUP BY genre
ORDER BY North_America DESC;

-- SQL query 7 — Top-selling genre for each platform
WITH PlatformGenre AS (
    SELECT
        console,
        genre,
        SUM(total_sales) AS total_sales
    FROM dbo.video_game_sales
    GROUP BY console, genre
),
RankedGenres AS (
    SELECT
        console,
        genre,
        total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY console
            ORDER BY total_sales DESC
        ) AS ranking
    FROM PlatformGenre
)
SELECT
    console,
    genre,
    ROUND(total_sales, 2) AS total_sales
FROM RankedGenres
WHERE ranking = 1
ORDER BY total_sales DESC;

-- SQL query 8 — yearly sales
SELECT
    release_year,
    ROUND(SUM(total_sales), 2) AS total_sales
FROM dbo.video_game_sales
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY total_sales DESC;

-- SQL Query 9 — Platform dominated each year
WITH YearlyPlatformSales AS (
    SELECT
        release_year,
        console,
        SUM(total_sales) AS total_sales
    FROM dbo.video_game_sales
    WHERE release_year IS NOT NULL
    GROUP BY release_year, console
),
RankedPlatforms AS (
    SELECT
        release_year,
        console,
        total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY release_year
            ORDER BY total_sales DESC
        ) AS ranking
    FROM YearlyPlatformSales
)
SELECT
    release_year,
    console,
    ROUND(total_sales, 2) AS total_sales
FROM RankedPlatforms
WHERE ranking = 1
ORDER BY release_year;

-- SQL Query 10 — Publisher's strongest genre
WITH PublisherGenre AS (
    SELECT
        publisher,
        genre,
        SUM(total_sales) AS total_sales
    FROM dbo.video_game_sales
    GROUP BY publisher, genre
),
RankedGenres AS (
    SELECT
        publisher,
        genre,
        total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY publisher
            ORDER BY total_sales DESC
        ) AS ranking
    FROM PublisherGenre
)
SELECT
    publisher,
    genre,
    ROUND(total_sales, 2) AS total_sales
FROM RankedGenres
WHERE ranking = 1
ORDER BY total_sales DESC;

-- SQL Query 11 — Top 10 games in North America
WITH RankedGames AS (
    SELECT
        title,
        console,
        genre,
        ROUND(na_sales, 2) AS na_sales,
        ROW_NUMBER() OVER (
            ORDER BY na_sales DESC
        ) AS ranking
    FROM dbo.video_game_sales
    WHERE na_sales IS NOT NULL
)
SELECT
    title,
    console,
    genre,
    na_sales
FROM RankedGames
WHERE ranking <= 10
ORDER BY ranking;

-- SQL Query 12 — Top 10 games in Japan
WITH RankedGames AS (
    SELECT
        title,
        console,
        genre,
        ROUND(jp_sales, 2) AS jp_sales,
        ROW_NUMBER() OVER (
            ORDER BY jp_sales DESC
        ) AS ranking
    FROM dbo.video_game_sales
    WHERE jp_sales IS NOT NULL
)
SELECT
    title,
    console,
    genre,
    jp_sales
FROM RankedGames
WHERE ranking <= 10
ORDER BY ranking;

-- SQL Query 13 — Top 10 games in PAL
WITH RankedGames AS (
    SELECT
        title,
        console,
        genre,
        ROUND(pal_sales, 2) AS pal_sales,
        ROW_NUMBER() OVER (
            ORDER BY pal_sales DESC
        ) AS ranking
    FROM dbo.video_game_sales
    WHERE pal_sales IS NOT NULL
)
SELECT
    title,
    console,
    genre,
    pal_sales
FROM RankedGames
WHERE ranking <= 10
ORDER BY ranking;


-- SQL Query 14 — Top 10 games in Other
WITH RankedGames AS (
    SELECT
        title,
        console,
        genre,
        ROUND(other_sales, 2) AS other_sales,
        ROW_NUMBER() OVER (
            ORDER BY other_sales DESC
        ) AS ranking
    FROM dbo.video_game_sales
    WHERE other_sales IS NOT NULL
)
SELECT
    title,
    console,
    genre,
    other_sales
FROM RankedGames
WHERE ranking <= 10
ORDER BY ranking;


-- Which publishers have the highest average sales per game-platform record,
--  considering only publishers with at least 50 records?
SELECT
    publisher,
    COUNT(*) AS total_records,
    ROUND(AVG(total_sales), 3) AS avg_sales,
    ROUND(SUM(total_sales), 2) AS total_sales
FROM dbo.video_game_sales
GROUP BY publisher
HAVING COUNT(*) >= 50
ORDER BY avg_sales DESC;

