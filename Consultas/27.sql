WITH d AS (
  SELECT geom FROM entrerios.departamentos WHERE nam ILIKE 'San Salvador'
),
fil AS (
  SELECT c.highway, ST_Intersection(c.geom, d.geom) AS geom
  FROM entrerios."Calles" c, d
  WHERE c.highway IN ('primary','secondary')
    AND c.geom && d.geom AND ST_Intersects(c.geom, d.geom)
)
SELECT highway,
       ROUND((SUM(ST_Length(geom::geography))/1000)::NUMERIC, 3) AS km
FROM fil
GROUP BY highway
ORDER BY km DESC;
