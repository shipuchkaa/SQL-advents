SELECT COUNT(DISTINCT flake_type) as count
FROM snowfall_log
WHERE fall_time::text LIKE '2025-12-24%';