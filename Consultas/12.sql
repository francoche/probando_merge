--12. Determinar la localidad más cercana a cualquier ruta en el departamento elegido.
WITH dept AS (
  SELECT geom FROM entrerios.departamentos WHERE nam ILIKE 'San Salvador'
),
loc AS (
  SELECT l.* FROM entrerios.localidades l
  inner join dept d on st_within(l.geom,d.geom)
),
red AS (
  SELECT r.geom FROM entrerios."Rutas" r
)
SELECT l.name, l.population,
       ROUND(
  MIN(ST_Distance(l.geom::geography, r.geom::geography))::NUMERIC
, 1) AS distancia_min_m
FROM loc l CROSS JOIN red r
GROUP BY l.id, l.name, l.population
ORDER BY distancia_min_m ASC
LIMIT 1;

