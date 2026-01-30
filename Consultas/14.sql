--14. Identificar los dos departamentos más alejados de Entre Ríos y los puntos extremos(ST_LongestLine).
SELECT
    d1.nam AS depto_a,
    d2.nam AS depto_b,
    ST_AsText(ST_LongestLine(d1.geom, d2.geom)) AS linea_max_wkt,
    ST_Distance(d1.geom::geography, d2.geom::geography) AS distancia_metros,
    ST_StartPoint(ST_LongestLine(d1.geom, d2.geom)) AS punto_inicio,
    ST_EndPoint(ST_LongestLine(d1.geom, d2.geom)) AS punto_fin
FROM
    entrerios.departamentos d1
JOIN
    entrerios.departamentos d2
    ON d1.id < d2.id
ORDER BY
    distancia_metros DESC

