SELECT
    order_id,
    user_id,
    total_amount,
    status,
    note,
CASE
	WHEN total_amount > 4000000 THEN 'Nguy hiem'
	ELSE 'Binh thuong'
END AS Alert_Level
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND (note LIKE '%gap%' OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;