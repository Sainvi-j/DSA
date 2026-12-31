# Write your MySQL query statement below
SELECT
    P1.category AS category1,
    P2.category AS category2,
    COUNT(DISTINCT A.user_id) AS customer_count

FROM ProductPurchases A

JOIN ProductInfo P1
    ON A.product_id = P1.product_id
JOIN ProductPurchases B
    ON A.user_id = B.user_id
JOIN ProductInfo P2
    ON B.product_id = P2.product_id

WHERE P1.category < P2.category

GROUP BY
    P1.category,
    P2.category

HAVING COUNT(DISTINCT A.user_id) >= 3

ORDER BY
    customer_count DESC,
    category1 ASC,
    category2 ASC;