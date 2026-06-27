WITH tabla1 AS(
SELECT id_conductor,estado,fecha_solicitud,
u1.prohibido AS estado_cliente,
u2.prohibido AS estado_conductor
FROM viajes v
JOIN usuarios u1 ON v.id_cliente=u1.usuario_id
JOIN usuarios u2 ON v.id_conductor=u2.usuario_id
WHERE (u1.prohibido='no') AND (u2.prohibido= 'no') AND (fecha_solicitud BETWEEN '2013-10-01' AND '2013-10-03')
),

tabla2 AS(
SELECT id_conductor,fecha_solicitud,
ROUND(COUNT(*) FILTER(WHERE estado IN ('cancelado_por_cliente','cancelado_por_conductor'))::DECIMAL/COUNT(*),3)
FROM tabla1
GROUP BY id_conductor,fecha_solicitud
)

SELECT*
FROM tabla2