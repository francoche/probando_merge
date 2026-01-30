--9. Calcular cuántos km de cada ruta atraviesan dicho departamento.
SELECT 
    r.ref AS codigo,
    ROUND(SUM(ST_Length(ST_Intersection(r.geom, d.geom)::geography) / 1000)::numeric, 2) AS km_en_departamento
FROM entrerios."Rutas" r
JOIN entrerios.departamentos d
    ON ST_Intersects(r.geom, d.geom)
WHERE d.nam = 'San Salvador'
   AND (r.ref ILIKE 'RN%' OR r.ref ILIKE
'RP%')
GROUP BY  r.ref
ORDER BY km_en_departamento DESC;

