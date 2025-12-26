SELECT oven_id, round(avg(baking_time_minutes), 1) AS avg_baking
FROM cookie_batches
GROUP BY oven_id;