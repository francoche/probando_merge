
--10. Generar un buffer de 5 km sobre rutas provinciales y contar cuántas localidades del
--departamento elegido quedan dentro.
with buffer  as(
select ST_Buffer(r.geom::geography, 5000)::geometry as buffer from entrerios."Rutas" r
WHERE (r.ref ILIKE '%RP%')
)
select d.nam,COUNT(DISTINCT l.id)  from entrerios.localidades l
join entrerios.departamentos d
ON ST_Within(l.geom, d.geom) 
    AND d.nam = 'San Salvador'
join buffer b on ST_Intersects(b.buffer,l.geom)
group by  d.nam



