SELECT log_date,
       mischief_score,
       ABS(mischief_score - LAG(mischief_score, 1, 0) OVER(ORDER by log_date)) as point_changes
FROM grinch_mischief_log;