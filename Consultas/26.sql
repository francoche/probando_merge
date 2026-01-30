WITH loc AS (
  SELECT id, name, ST_Buffer(geom::geography, 1000)::geometry AS loc_geom
  FROM entrerios."localidades"
),
len AS (
  SELECT l.name,
         SUM(ST_Length(ST_Intersection(c.geom, l.loc_geom)::geography))/1000.0 AS km_calles,
         ST_Area(l.loc_geom::geography)/1e6 AS km2
  FROM loc l
  JOIN entrerios."Calles" c ON c.geom && l.loc_geom AND ST_Intersects(c.geom, l.loc_geom)
  GROUP BY l.name, l.loc_geom
)
SELECT name, km_calles, km2, (km_calles/km2) AS densidad_urbana
FROM len
ORDER BY densidad_urbana DESC
LIMIT 1;
