--31. Calcular qué porcentaje del departamento elegido corresponde a suelo agrícola vs. otros usos.
WITH depto AS (
  SELECT geom
  FROM entrerios."departamentos"
  where nam='San Salvador'
),
suelo_intersect AS (
  SELECT 
    CASE 
      WHEN
	  --Suelo sansa
      --suelos de grado 1
	 t_1 in ('Peludertes','Peluderte argiacuico','Hapludoles','Hapludoles fluvéntico','Argiacuoles','Argiacuoles vérticos') or
	  --suelos de grado 2
	 t_2 in ('Haplumbrepte','Haplumbrepte fluvénticos','Argiacuoles','Argiacuoles vérticos')
        THEN 'agrícola'
      ELSE 'otros'
    END AS categoria,
    ST_Area(ST_Intersection(s.geom, d.geom)::geography) / 1000000 AS area_km2
  FROM entrerios."suelos" s
  JOIN depto d
    ON ST_Intersects(s.geom, d.geom)  
),
sumas AS (
  SELECT categoria, SUM(area_km2) AS area
  FROM suelo_intersect
  GROUP BY categoria
)
SELECT 
  categoria AS uso,
  ROUND(area::NUMERIC, 1) AS area_km2,
  ROUND((area * 100 / SUM(area) OVER ())::NUMERIC, 2) AS porcentaje
FROM sumas
ORDER BY porcentaje DESC;

















