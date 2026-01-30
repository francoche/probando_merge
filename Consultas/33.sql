WITH zona_agricola AS (
SELECT s.geom
FROM entrerios."suelos" s
JOIN entrerios.departamentos d
ON ST_Intersects(s.geom, d.geom)
WHERE d.nam = 'San Salvador'
and
(--Suelo sansa
      --suelos de grado 1
	 t_1 in ('Peludertes','Peluderte argiacuico','Hapludoles','Hapludoles fluvéntico','Argiacuoles','Argiacuoles vérticos') or
	  --suelos de grado 2
	 t_2 in ('Haplumbrepte','Haplumbrepte fluvénticos','Argiacuoles','Argiacuoles vérticos'))
    
),       
rutas AS (
SELECT r.geom, r.name, r.ref
FROM entrerios."Rutas" r
JOIN entrerios.departamentos d
ON ST_Intersects(r.geom, d.geom)
AND r.ref ILIKE 'RN%' -- filtra solo rutas nacionales
where d.nam = 'San Salvador'
)
SELECT
r.name AS ruta,
r.ref AS referencia,
ST_Intersection(r.geom, a.geom) AS intersecion,
ST_Length(ST_Intersection(r.geom, a.geom)) AS longitud_int
FROM rutas r
JOIN zona_agricola a
ON ST_Intersects(r.geom, a.geom)
WHERE ST_Length(ST_Intersection(r.geom, a.geom)) > 0
ORDER BY longitud_int DESC;