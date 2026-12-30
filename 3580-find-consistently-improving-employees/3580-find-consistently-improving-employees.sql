# Write your MySQL query statement below
SELECT e.employee_id,
       e.name,
       MAX(CASE WHEN r.rn = 1 THEN r.rating END)
     - MAX(CASE WHEN r.rn = 3 THEN r.rating END) AS improvement_score
FROM (
    SELECT employee_id, rating,
           ROW_NUMBER() OVER (PARTITION BY employee_id ORDER BY review_date DESC) AS rn
    FROM performance_reviews
) r
JOIN employees e ON e.employee_id = r.employee_id
WHERE r.rn <= 3
GROUP BY e.employee_id, e.name
HAVING COUNT(*) = 3
   AND MAX(CASE WHEN r.rn = 3 THEN r.rating END) < MAX(CASE WHEN r.rn = 2 THEN r.rating END)
   AND MAX(CASE WHEN r.rn = 2 THEN r.rating END) < MAX(CASE WHEN r.rn = 1 THEN r.rating END)
ORDER BY improvement_score DESC, e.name ASC;