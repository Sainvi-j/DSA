# Write your MySQL query statement below
SELECT name, unique_id
FROM Employees e
LEFT JOIN EmployeeUNI u
ON e.id = u.id;