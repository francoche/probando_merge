--11. Calcular la densidad vial (km de rutas/km2) y compararla con el promedio provincial.
WITH dept AS (
  SELECT nam, geom FROM entrerios.departamentos WHERE nam ILIKE 'Diamante'
),
red AS ( -- todas las rutas/calles que consideres “viales”
  SELECT c.geom FROM entrerios."Calles" c
),
len_por_depto AS (  -- todas las longitudes por dpto
  SELECT d.nam,
         SUM(ST_Length(ST_Intersection(r.geom, d.geom)::geography))/1000.0 AS km_rutas,
         ST_Area(d.geom::geography)/1e6 AS km2
  FROM entrerios.departamentos d
  JOIN red r ON r.geom && d.geom AND ST_Intersects(r.geom, d.geom)
  GROUP BY d.nam, d.geom
),
dens AS (
  SELECT nam, km_rutas, km2, (km_rutas/km2) AS densidad
  FROM len_por_depto
)
SELECT
  (SELECT densidad FROM dens WHERE nam ILIKE 'Diamante') AS dens_san_salvador,
  (SELECT AVG(densidad) FROM dens) AS dens_prom_provincial;
--10-Calcular la densidad vial (km de rutas/km2) y compararla con el promedio provincial.
SELECT d.nam AS departamento,
--calculo el area en m2 y luego paso a km2
ST_Area(d.geom::geography)/1000000 AS area_km2, 
--longitud de rutas en km
SUM(ST_Length(r.geom::geography)/1000) AS km_rutas, --
--densidad km_rutas/area_km2
SUM(ST_Length(r.geom::geography)/1000) /
(ST_Area(d.geom::geography)/1000000) AS densidad_vial
FROM entrerios.departamentos d
inner JOIN entrerios."Rutas" r
ON ST_Intersects(r.geom, d.geom)
WHERE d.nam = 'San Salvador'
GROUP BY d.nam, d.geom
UNION 
SELECT 'Entre_r' AS provincia,
--Uno la geografia de los departamentos y luego calculo el area en m2 y luego paso a km2
ST_Area(ST_Union(d.geom)::geography)/1000000 AS area_km2, --
SUM(ST_Length(r.geom::geography)/1000) AS km_rutas_entrer, 
SUM(ST_Length(r.geom::geography)/1000) /
(ST_Area(ST_Union(d.geom)::geography)/1000000) AS
densidad_vial_promedio
FROM entrerios.departamentos d
inner JOIN entrerios."Rutas" r
ON ST_Intersects(r.geom, d.geom);
