CREATE OR REPLACE FUNCTION localidades_cercas_min_dist(radio DOUBLE PRECISION)
RETURNS TABLE (
    nombre_localidad TEXT,
    ruta_ref TEXT,
    distancia_m NUMERIC
) AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT ON (l.name)
        l.name::TEXT AS nombre_localidad,
        r.ref::TEXT AS ruta_ref,
        ST_Distance(l.geom::geography, r.geom::geography)::NUMERIC AS distancia_m 
    FROM 
        entrerios.localidades l
    JOIN 
        entrerios."Rutas" r 
        ON r.ref LIKE 'RN%'
    
    WHERE ST_DWithin(l.geom::geography, r.geom::geography, radio)
    ORDER BY 
        l.name,           
        distancia_m ASC;  D
END;
$$ LANGUAGE plpgsql;

SELECT * FROM localidades_cercas_min_dist(5000);


