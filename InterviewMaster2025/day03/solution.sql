WITH ranked AS (
  SELECT prank_id, target_name, prank_description, evilness_score, created_at,
        RANK() OVER(
                    PARTITION BY target_name
                    ORDER BY evilness_score DESC, created_at DESC
                    ) AS max_evil
  FROM grinch_prank_ideas
)

SELECT prank_id, target_name, prank_description, evilness_score, created_at FROM ranked
  WHERE max_evil = 1;