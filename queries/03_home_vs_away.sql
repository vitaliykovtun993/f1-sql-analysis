-- ============================================
-- F1 Race Analysis — Home vs Away Performance
-- ============================================

-- Query 1: Do drivers perform better at their home Grand Prix?
WITH nationality_map AS (
    SELECT *
    FROM (VALUES
        ('British',     'UK'),
        ('German',      'Germany'),
        ('Spanish',     'Spain'),
        ('Finnish',     'Finland'),
        ('Brazilian',   'Brazil'),
        ('French',      'France'),
        ('Italian',     'Italy'),
        ('Austrian',    'Austria'),
        ('Dutch',       'Netherlands'),
        ('Australian',  'Australia'),
        ('Canadian',    'Canada'),
        ('American',    'USA'),
        ('Mexican',     'Mexico'),
        ('Japanese',    'Japan'),
        ('Polish',      'Poland'),
        ('Danish',      'Denmark'),
        ('Swedish',     'Sweden'),
        ('Belgian',     'Belgium'),
        ('Swiss',       'Switzerland'),
        ('Monegasque',  'Monaco')
    ) AS t(nationality, country)
),
race_data AS (
    SELECT
        d."driverId"
        , d.forename || ' ' || d.surname AS driver
        , d.nationality
        , ci.country AS circuit_country
        , r."position"::numeric AS finish_pos
    FROM results r
    JOIN races ra ON r."raceId" = ra."raceId"
    JOIN drivers d ON r."driverId" = d."driverId"
    JOIN circuits ci ON ra."circuitId" = ci."circuitId"
    WHERE r."position" ~ '^[0-9]+$'
)
SELECT
    rd.driver
    , rd.nationality
    , ROUND(AVG(finish_pos) FILTER (
        WHERE circuit_country = (
            SELECT nm.country FROM nationality_map nm
            WHERE nm.nationality = rd.nationality
        )
    ), 2) AS avg_home_pos
    , ROUND(AVG(finish_pos) FILTER (
        WHERE circuit_country != (
            SELECT nm.country FROM nationality_map nm
            WHERE nm.nationality = rd.nationality
        )
    ), 2) AS avg_away_pos
    , ROUND(AVG(finish_pos) FILTER (
        WHERE circuit_country = (
            SELECT nm.country FROM nationality_map nm
            WHERE nm.nationality = rd.nationality
        )
    ) - AVG(finish_pos) FILTER (
        WHERE circuit_country != (
            SELECT nm.country FROM nationality_map nm
            WHERE nm.nationality = rd.nationality
        )
    ), 2) AS difference
FROM race_data rd
GROUP BY rd."driverId", rd.driver, rd.nationality
HAVING COUNT(*) FILTER (
    WHERE circuit_country = (
        SELECT nm.country FROM nationality_map nm
        WHERE nm.nationality = rd.nationality
    )
) >= 5
ORDER BY difference;