SELECT
    us_state,
    argMax(cat_id, amount) AS cat_id,
    max(amount) AS amount
FROM hw2.transactions
GROUP BY us_state
ORDER BY us_state;
