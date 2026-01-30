--13. Localidad más al norte de Entre Ríos.
SELECT name
FROM entrerios.localidades
ORDER BY ST_YMax(geom) DESC
limit 1
 

