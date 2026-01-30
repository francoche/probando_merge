--16. Longitud total de cursos de agua en el departamento elegido.
WITH dept AS (
  SELECT geom FROM entrerios.departamentos WHERE nam ILIKE 'San Salvador'
)
SELECT SUM(ST_Length(a.geom::geography)/1000) AS km_agua
FROM entrerios."Agua" as a
JOIN dept d on ST_Intersects(a.geom, d.geom)



