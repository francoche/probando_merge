WITH zona_agricola AS (
SELECT s.geom
FROM entrerios."suelos" s
JOIN entrerios.departamentos d
ON ST_Intersects(s.geom, d.geom)
WHERE d.nam = 'San Salvador'
and
--Suelo sansa
    (--Suelo sansa
      --suelos de grado 1
	 t_1 in ('Peludertes','Peluderte argiacuico','Hapludoles','Hapludoles fluvéntico','Argiacuoles','Argiacuoles vérticos') or
	  --suelos de grado 2
	 t_2 in ('Haplumbrepte','Haplumbrepte fluvénticos','Argiacuoles','Argiacuoles vérticos')))
    
       
SELECT l.name AS localidad, l.geom
FROM entrerios.localidades as l
JOIN zona_agricola a
ON ST_DWithin(l.geom::geography, a.geom::geography, 10000) --a 10km 
GROUP BY l.name, l.geom
order by l.name
















