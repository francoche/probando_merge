CREATE OR REPLACE FUNCTION unir_departamentos_lindantes(
    id_depto1 INTEGER,
    id_depto2 INTEGER
)
RETURNS GEOMETRY AS
$$
DECLARE
    geom1 GEOMETRY;
    geom2 GEOMETRY;
BEGIN
    
    SELECT geom INTO geom1
    FROM entrerios.departamentos
    WHERE id = id_depto1;

    
    SELECT geom INTO geom2
    FROM entrerios.departamentos
    WHERE id = id_depto2;

    
    IF ST_Touches(geom1, geom2) THEN
        
        RETURN ST_Union(geom1, geom2);
    ELSE
        
        RETURN NULL; 
    END IF;
END;
$$
LANGUAGE plpgsql;

select unir_departamentos_lindantes(6,9)


select id,nam from entrerios.departamentos where nam='San Salvador' or nam='Concordia'