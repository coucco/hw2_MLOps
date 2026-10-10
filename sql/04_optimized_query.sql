SELECT
    us_state,
    argMaxMerge(cat_id_state) AS cat_id,
    maxMerge(amount_state) AS amount
FROM hw2.transactions_optimized
GROUP BY us_state
ORDER BY us_state;
