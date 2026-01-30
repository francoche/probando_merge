--6. Ranking de departamentos por superficie (ST_Area).
SELECT
    nam,
    ST_Area(geom::geography) / 1000000 AS area_km2 
FROM
    entrerios.departamentos
ORDER BY
    area_km2 DESC;