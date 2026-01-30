
--15. Localidades aisladas: a más de 20 km de cualquier ruta nacional en el departamento elegido.
WITH dept AS (
  SELECT geom FROM entrerios.departamentos WHERE nam ILIKE 'San Salvador'
),
loc AS (
  SELECT l.* FROM entrerios.localidades l, dept d
  WHERE ST_Intersects(l.geom, d.geom)
),
rn AS ( -- rutas nacionales
  SELECT c.geom FROM entrerios."Rutas" c
  WHERE c.ref ILIKE 'RN%' 
)
SELECT l.name
FROM loc l
WHERE NOT EXISTS (
  SELECT 1 FROM rn
  WHERE ST_DWithin(l.geom::geography, rn.geom::geography, 20000)  -- 20 km
);

