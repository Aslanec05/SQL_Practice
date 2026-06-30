WITH RECURSIVE numbers(n) AS (
    SELECT ABS(RANDOM() % 41) + 10
    UNION ALL
    SELECT ABS(RANDOM() % 41) + 10 FROM numbers
    LIMIT 20
)
SELECT n AS number FROM numbers;