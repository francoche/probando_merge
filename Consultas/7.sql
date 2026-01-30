--7. Superficie total de Entre Ríos y cantidad de departamentos.
select count(t1.nam) ,sum(t1.area_km2)from(
SELECT
    nam,
    ST_Area(geom::geography) / 1000000 AS area_km2 
FROM
    entrerios.departamentos
ORDER BY
    area_km2 DESC)as t1