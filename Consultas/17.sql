
--17. Intersecciones entre rutas y ríos en el departamento elegido (ST_Intersects).
WITH dept AS (
  SELECT geom 
  FROM entrerios."departamentos"
  WHERE nam ILIKE 'San Salvador'
)
SELECT 
  r.name AS ruta,
  a.name AS rio
FROM entrerios."Rutas" AS r
JOIN entrerios."Agua" AS a
  ON ST_Intersects(r.geom, a.geom)
JOIN dept d 
  ON ST_Intersects(r.geom, d.geom) 
ORDER BY r.name, a.name;


