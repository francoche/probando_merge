--20. Script SQL: calcular el MBR de Entre Ríos y un rectángulo ampliado 10%.
WITH coords AS (
    SELECT 
        ST_XMin(ST_Extent(geom)) AS xmin,
        ST_XMax(ST_Extent(geom)) AS xmax,
        ST_YMin(ST_Extent(geom)) AS ymin,
        ST_YMax(ST_Extent(geom)) AS ymax,
        ST_SRID(ST_Extent(geom)) AS srid
    FROM 
        entrerios.departamentos
),
ampliado AS (
    SELECT 
        srid,
        xmin,
        xmax,
        ymin,
        ymax,
        xmin - (xmax - xmin) * 0.1 AS xmin_a,
        xmax + (xmax - xmin) * 0.1 AS xmax_a,
        ymin - (ymax - ymin) * 0.1 AS ymin_a,
        ymax + (ymax - ymin) * 0.1 AS ymax_a
    FROM 
        coords
)
SELECT 
    'MBR Original (Entre Ríos)' AS tipo_mbr,
    ST_MakeEnvelope(xmin, ymin, xmax, ymax, srid) AS geom 
FROM 
    ampliado
UNION ALL
SELECT 
    'MBR Ampliado (10%)' AS tipo_mbr,
    ST_MakeEnvelope(xmin_a, ymin_a, xmax_a, ymax_a, srid) AS geom
FROM 
    ampliado;
