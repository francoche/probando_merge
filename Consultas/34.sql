
WITH buffer_g AS (
    -- 1. Se crea un buffer de 10km a los suelos con erosion severa
    SELECT
	    t_1,
        eros_act,
        ST_Buffer(geom, 10000) AS buffer_geom
    FROM entrerios.suelos
	where eros_act = 'Erosión severa'
)
-- 2. Se filtran las localidades que intersecten con el buffer de los suelos erosionados
SELECT distinct
    d.nam,l.name,b.t_1
FROM
    entrerios."localidades" l
INNER JOIN 
entrerios.departamentos d on ST_Within(l.geom,d.geom)
INNER JOIN
    buffer_g b ON ST_Intersects(l.geom, b.buffer_geom)
	group by  d.nam,l.name,b.t_1



