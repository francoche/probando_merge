--5. Calcular la frontera común entre el departamento elegido y un vecino.
SELECT
    t1.nam AS departamento_1, 
    t2.nam AS departamento_2,
    ST_Intersection(t1.geom, t2.geom) AS frontera_comun 
FROM
    entrerios.departamentos AS t1,
    entrerios.departamentos AS t2
WHERE
    t1.nam = 'San Salvador'  -- El primer departamento
    AND t2.nam = 'Concordia'    -- El departamento vecino
    AND ST_Intersects(t1.geom, t2.geom);