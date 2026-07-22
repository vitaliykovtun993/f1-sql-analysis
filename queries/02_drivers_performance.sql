-- ============================================
-- F1 Race Analysis — Drivers Performance
-- ============================================

-- Query 1: Who won the drivers championship each season?
WITH cte AS (
    SELECT
        r.year
        , d.forename
        , d.surname
        , SUM(rs.points) AS total_points
        , RANK() OVER (PARTITION BY r.year ORDER BY SUM(rs.points) DESC) AS rnk
    FROM results rs
    JOIN races r ON rs."raceId" = r."raceId"
    JOIN drivers d ON rs."driverId" = d."driverId"
    GROUP BY r.year, d.forename, d.surname
)
SELECT year, forename, surname, total_points
FROM cte
WHERE rnk = 1
ORDER BY year;


-- Query 2: How did the top 5 drivers accumulate points throughout 2024?
WITH top5 AS (
    SELECT
        r."driverId"
        , SUM(r.points) AS total_points
    FROM results r
    JOIN races r2 ON r."raceId" = r2."raceId"
    WHERE r2."year" = 2024
    GROUP BY 1
    ORDER BY total_points DESC
    LIMIT 5
),
race_points AS (
    SELECT
        ra.round
        , ra.name AS race_name
        , d.forename || ' ' || d.surname AS driver
        , r.points
        , SUM(r.points) OVER (
            PARTITION BY r."driverId"
            ORDER BY ra.round
        ) AS cumulative_points
    FROM results r
    JOIN races ra ON r."raceId" = ra."raceId"
    JOIN drivers d ON r."driverId" = d."driverId"
    JOIN top5 t ON r."driverId" = t."driverId"
    WHERE ra.year = 2024
)
SELECT *
FROM race_points
ORDER BY round, cumulative_points DESC;


-- Query 3: Who won races starting outside of pole position?
SELECT
    d.forename || ' ' || d.surname AS driver
    , r2."name" AS race_name
    , r2."year"
    , r.grid AS start_position
    , r.grid - r."position"::integer AS positions_gained
FROM results r
JOIN races r2 ON r."raceId" = r2."raceId"
JOIN drivers d ON r."driverId" = d."driverId"
WHERE r.grid != 1
    AND r."position" = '1'
ORDER BY positions_gained DESC;