--8. Listar las rutas nacionales y provinciales que atraviesan el departamento elegido.
SELECT DISTINCT       
r.ref AS codigo   
FROM entrerios."Rutas" r
JOIN entrerios.departamentos d
    ON ST_Intersects(r.geom, d.geom)
WHERE (r.ref ILIKE 'RN%' OR r.ref ILIKE 'RP%') and d.nam ='San Salvador'
GROUP BY r.ref


