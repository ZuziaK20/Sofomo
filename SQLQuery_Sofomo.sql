WITH CorrectMappingT_A AS (
    SELECT a.dimension_1, m.correct_dimension_2 AS dimension_2, SUM(DISTINCT a.measure_1) AS SumMeasure_1
    FROM TABLE_A a
    JOIN MAP m ON a.dimension_1 = m.dimension_1
    GROUP BY a.dimension_1, m.correct_dimension_2
),
CorrectMappingT_B AS (
    SELECT b.dimension_1, m.correct_dimension_2 AS dimension_2, SUM(DISTINCT b.measure_2) AS SumMeasure_2
    FROM TABLE_B b
    JOIN MAP m ON b.dimension_1 = m.dimension_1
    GROUP BY b.dimension_1, m.correct_dimension_2
)
SELECT
    COALESCE(a.dimension_1, b.dimension_1) AS dimension_1,
    COALESCE(a.dimension_2, b.dimension_2) AS dimension_2,
    COALESCE(a.SumMeasure_1, 0) AS measure_1,
    COALESCE(b.SumMeasure_2, 0) AS measure_2
FROM CorrectMappingT_A a
FULL OUTER JOIN CorrectMappingT_B b
    ON a.dimension_1 = b.dimension_1
   AND a.dimension_2 = b.dimension_2;
