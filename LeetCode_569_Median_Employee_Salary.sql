WITH t1 AS (
SELECT*,ROW_NUMBER() OVER(PARTITION BY empresa ORDER BY salario) AS ranking,
COUNT(*) OVER(PARTITION BY empresa) AS total
FROM employee
ORDER BY empresa,salario ASC
), t2 AS(
SELECT*,CASE
			WHEN ranking in ((total+1)/2,(total+2)/2) THEN ranking
		END AS mediana
FROM t1
)

SELECT id,empresa,salario
FROM t2
WHERE ranking=mediana