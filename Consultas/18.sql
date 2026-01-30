--18. Departamentos críticos: densidad vial < promedio y superficie de cursos de agua > promedio.
WITH
len_rutas AS (
  SELECT d.id, d.nam,
         SUM(ST_Length(ST_Intersection(c.geom, d.geom)::geography))/1000.0 AS km_rutas,
         ST_Area(d.geom::geography)/1e6 AS km2
  FROM entrerios.departamentos d
  JOIN entrerios."Calles" c ON c.geom && d.geom AND ST_Intersects(c.geom, d.geom)
  GROUP BY d.id, d.nam, d.geom
),
dens AS (
  SELECT id, nam, km_rutas/km2 AS dens
  FROM len_rutas
),
len_agua AS (
  SELECT d.id,
         SUM(ST_Length(ST_Intersection(a.geom, d.geom)::geography))/1000.0 AS km_agua
  FROM entrerios.departamentos d
  JOIN entrerios."Agua" a ON a.geom && d.geom AND ST_Intersects(a.geom, d.geom)
  GROUP BY d.id
),
prom AS (
  SELECT (SELECT AVG(dens) FROM dens) AS dens_prom,
         (SELECT AVG(km_agua) FROM len_agua) AS agua_prom
)
SELECT d.nam, dens.dens, la.km_agua
FROM dens
JOIN len_agua la USING (id), prom p, entrerios.departamentos d
WHERE d.id = dens.id
  AND dens.dens < p.dens_prom
  AND la.km_agua > p.agua_prom
ORDER BY dens.dens ASC;







