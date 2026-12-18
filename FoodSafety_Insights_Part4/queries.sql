
-- 1. Basic SELECT
SELECT est_id, name, borough
FROM establishments
ORDER BY name
LIMIT 10;

-- 2. Filter establishments
SELECT *
FROM establishments
WHERE borough = 'Northfield'
LIMIT 10;

-- 3. Distinct cuisines
SELECT DISTINCT cuisine
FROM establishments
ORDER BY cuisine;

-- 4. Establishment count by borough
SELECT borough, COUNT(*) AS total
FROM establishments
GROUP BY borough;

-- 5. Inspection count by grade
SELECT grade, COUNT(*) AS total
FROM inspections
GROUP BY grade;

-- 6. Average score by grade
SELECT grade, ROUND(AVG(score), 2) AS average_score
FROM inspections
GROUP BY grade;

-- 7. Most common violation codes
SELECT violation_code, COUNT(*) AS total
FROM violations
GROUP BY violation_code
ORDER BY total DESC
LIMIT 10;

-- 8. Four-table join
SELECT e.name, i.inspection_date, i.score,
       v.violation_code, vc.category
FROM establishments e
JOIN inspections i ON e.est_id = i.est_id
JOIN violations v ON i.inspection_id = v.inspection_id
JOIN violation_codes vc ON v.violation_code = vc.violation_code
LIMIT 10;

-- 9. Establishments never inspected
SELECT e.est_id, e.name
FROM establishments e
LEFT JOIN inspections i ON e.est_id = i.est_id
WHERE i.inspection_id IS NULL;

-- 10. Join fan-out correction
SELECT COUNT(DISTINCT i.inspection_id) AS unique_inspections
FROM inspections i
JOIN violations v ON i.inspection_id = v.inspection_id;

-- 11. Repeat offenders CTE
WITH repeat_offenders AS (
    SELECT est_id, COUNT(*) AS inspection_count
    FROM inspections
    GROUP BY est_id
    HAVING COUNT(*) >= 3
)
SELECT * FROM repeat_offenders
ORDER BY inspection_count DESC;

-- 12. ROW_NUMBER
SELECT est_id, score,
       ROW_NUMBER() OVER (
           PARTITION BY est_id ORDER BY inspection_year DESC
       ) AS row_num
FROM inspections;

-- 13. RANK and DENSE_RANK
SELECT score,
       RANK() OVER (ORDER BY score DESC) AS rank_num,
       DENSE_RANK() OVER (ORDER BY score DESC) AS dense_rank_num
FROM inspections;

-- 14. NTILE
SELECT score,
       NTILE(4) OVER (ORDER BY score) AS score_group
FROM inspections;

-- 15. Running total
SELECT inspection_id, score,
       SUM(score) OVER (
           ORDER BY inspection_year, inspection_month, inspection_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_total
FROM inspections
WHERE score IS NOT NULL;

-- 16. LAG
SELECT est_id, score,
       LAG(score) OVER (
           PARTITION BY est_id ORDER BY inspection_year, inspection_month
       ) AS previous_score
FROM inspections
WHERE score IS NOT NULL;
