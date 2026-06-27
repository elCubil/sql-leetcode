WITH t1 AS(
SELECT*, SUM(frecuencia) OVER(ORDER BY num) AS limite_superior
FROM frecuencias
),t2 AS(
SELECT*,(limite_superior-frecuencia+1) AS limite_inferior
FROM t1
),t3 AS(
SELECT*,SUM(frecuencia)OVER() AS total
FROM t2
),t4 AS(
SELECT*, CASE
			WHEN ((total+1)/2>= limite_inferior) AND ((total+1)/2<=limite_superior) OR ((total+2)/2>= limite_inferior) AND ((total+2)/2<=limite_superior) THEN 'mediana'
			ELSE 'no_mediana'
		END AS ubicacion_mediana
FROM t3
)

SELECT ROUND(AVG(num),2) AS mediana
FROM t4
WHERE ubicacion_mediana='mediana'