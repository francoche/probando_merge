


SELECT 
    t2.nam  
FROM 
    entrerios.departamentos AS t1,  
    entrerios.departamentos AS t2   
WHERE 
    t1.nam = 'San Salvador'  
    AND ST_Touches(t1.geom, t2.geom)   
    AND t1.nam <> t2.nam;
--4. Obtener los departamentos lindantes con el departamento elegido.
SELECT
    t2.nam
FROM
    entrerios.departamentos AS t1,
    entrerios.departamentos AS t2
WHERE
    t1.nam = 'San Salvador'
    AND ST_DWithin(t1.geom, t2.geom, 0.00001) 
    AND t1.nam <> t2.nam;	
	
--ST_Touches solo devuelve true si las geometrías comparten borde pero no se superponen.
--Entonces, si tus polígonos tienen pequeñas superposiciones o huecos, no se consideran "touching".