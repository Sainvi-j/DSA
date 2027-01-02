# Write your MySQL query statement below
WITH ValidStores AS (
    SELECT store_id, MAX(price) AS max_price, MIN(price) AS min_price
    FROM Inventory
    GROUP BY store_id
    HAVING COUNT(1) >= 3
)

SELECT
    s.store_id, s.store_name, s.location,
    i_exp.product_name AS most_exp_product,
    i_cheap.product_name AS cheapest_product,
    ROUND(i_cheap.quantity / i_exp.quantity, 2) AS imbalance_ratio
FROM ValidStores vs
JOIN Inventory i_exp ON i_exp.store_id = vs.store_id AND i_exp.price = vs.max_price
JOIN Inventory i_cheap ON i_cheap.store_id = vs.store_id AND i_cheap.price = vs.min_price
JOIN Stores s ON s.store_id = vs.store_id
WHERE i_exp.quantity < i_cheap.quantity
ORDER BY imbalance_ratio DESC, store_name ASC