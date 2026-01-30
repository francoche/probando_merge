--22. ST_ClusterKMeans: agrupar localidades del departamento elegido en 3 clusters y calcular centroides.
WITH loc AS (
  SELECT l.id, l.name, l.geom
  FROM entrerios.localidades l
  JOIN entrerios.departamentos d
    ON ST_Intersects(l.geom, d.geom)
  WHERE d.nam ILIKE 'San Salvador'
),
k AS (
  SELECT id, name, geom,
         ST_ClusterKMeans(geom, 2) OVER () AS cid
  FROM loc
)
SELECT cid,
       COUNT(*) AS cant_localidades,
       ST_AsText(ST_Centroid(ST_Collect(geom))) AS centroide_geom
FROM k
GROUP BY cid
ORDER BY cid;





