WITH t1 AS(

SELECT id,s.id_empleado,monto,fecha,t.id_departamento
FROM salary s JOIN trabajadores t
ON s.id_empleado=t.id_empleado
),t2 AS(
SELECT*,EXTRACT(MONTH FROM fecha) AS mes,EXTRACT(YEAR FROM fecha) AS año
FROM t1
),t3 AS(
SELECT*,CASE
			WHEN (ROUND(AVG(monto)OVER(PARTITION BY año,mes,id_departamento),2))>(ROUND(AVG(monto) OVER(PARTITION BY año,mes),2)) THEN 'prom dep mayor'
			WHEN (ROUND(AVG(monto)OVER(PARTITION BY año,mes,id_departamento),2))<(ROUND(AVG(monto) OVER(PARTITION BY año,mes),2)) THEN 'prom dep menor'
			ELSE 'promedios iguales'
		END AS comparacion
FROM t2
)

SELECT DISTINCT id_departamento,mes,año,comparacion
FROM t3