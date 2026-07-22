-- ============================================
-- F1 Race Analysis — Pit Stops Analysis
-- ============================================

-- Query 1: How many pit stops on average were made per race in 2024?
WITH ps_count AS (
    SELECT
        r."year"
        , ps."raceId"
        , COUNT(*) AS pit_stops_count
    FROM pit_stops ps
    LEFT JOIN races r ON ps."raceId" = r."raceId"
    GROUP BY 1, 2
)
SELECT AVG(pit_stops_count) AS avg_pit_stops
FROM ps_count
WHERE "year" = 2024;


-- Query 2: Which team had the fastest pit stop in 2023?
SELECT
    c."name"
    , MIN(ps.duration::numeric) AS fastest_pit_stop
FROM results r
JOIN races r2 ON r."raceId" = r2."raceId"
JOIN pit_stops ps ON r."raceId" = ps."raceId"
                 AND r."driverId" = ps."driverId"
JOIN constructors c ON r."constructorId" = c."constructorId"
WHERE r2.year = 2023
    AND ps.duration NOT LIKE '%:%'
GROUP BY 1
ORDER BY 2;