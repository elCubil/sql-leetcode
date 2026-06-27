WITH t1 AS(

SELECT*,CASE
			WHEN (fecha-1)=LAG(fecha,1)OVER(ORDER BY fecha) THEN 1
			ELSE 0
			END AS f1
		,CASE
			WHEN personas>=100 THEN 1
			ELSE 0
		END AS f2		
FROM visitas
),t2 AS(

SELECT*, SUM(
			CASE
				WHEN f1=0 OR f2=0 THEN 1
				ELSE 0
			END) OVER (ORDER BY id)AS islas
FROM t1
),t3 AS(

SELECT*, COUNT(islas)FILTER(WHERE f2=1)OVER(PARTITION BY islas) AS cantidad_grupo
FROM t2
)

SELECT id,fecha,personas
FROM t3
WHERE cantidad_grupo>=3 AND f2=1