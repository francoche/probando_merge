
WITH len_ss AS (
  SELECT SUM(ST_Length(ST_Intersection(c.geom, d.geom)::geography))/1000 AS km_calles
  FROM entrerios."Calles" as c
  JOIN entrerios."departamentos" as d
  ON ST_Intersects(c.geom, d.geom)
  WHERE nam ILIKE 'Diamante'
),
len_prov AS (
  SELECT d2.nam,
         SUM(ST_Length(ST_Intersection(c.geom, d2.geom)::geography))/1000.0 AS km_calles
  FROM entrerios.departamentos d2
  JOIN entrerios."Calles" c ON c.geom && d2.geom AND ST_Intersects(c.geom, d2.geom)
  GROUP BY d2.nam
)
SELECT (SELECT km_calles FROM len_ss) AS km_san_salvador,
       (SELECT AVG(km_calles) FROM len_prov) AS km_prom_provincial;





-- Kilometros de calles en diamante
SELECT SUM(ST_Length(ST_Intersection(r.geom::geography,
d.geom::geography))/1000) AS km_calle_en_diamante
FROM entrerios."Calles" r
JOIN entrerios.departamentos d
ON ST_Intersects(r.geom, d.geom)
WHERE d.nam = 'Diamante'
-- Promedio de kilómetros de calles por departamento en la

SELECT AVG(km_calle) AS promedio_km_calles_er
FROM (SELECT d.nam AS departamento,
SUM(ST_Length(ST_Intersection(r.geom::geography,
d.geom::geography)) / 1000) AS km_calle
FROM entrerios."Calles" r
JOIN entrerios.departamentos d
ON ST_Intersects(r.geom, d.geom)
GROUP BY d.nam) AS sub;

