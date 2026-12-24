# Write your MySQL query statement below
SELECT 
    a.visited_on,
    SUM(b.amount) AS amount,
    ROUND(SUM(b.amount) / 7, 2) AS average_amount
FROM (SELECT visited_on, SUM(amount) AS amount FROM Customer GROUP BY visited_on) a
JOIN (SELECT visited_on, SUM(amount) AS amount FROM Customer GROUP BY visited_on) b
  ON DATEDIFF(a.visited_on, b.visited_on) BETWEEN 0 AND 6
WHERE a.visited_on >= (SELECT MIN(visited_on) FROM Customer) + INTERVAL 6 DAY
GROUP BY a.visited_on
ORDER BY a.visited_on;