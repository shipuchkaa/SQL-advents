with ranked as (SELECT builder_id,
                       builder_name,
                       COUNT(DISTINCT candy_type) as uniq
                FROM gingerbread_designs
                GROUP BY builder_id, builder_name
                ORDER BY uniq DESC)

SELECT builder_id, builder_name, uniq
FROM ranked
WHERE uniq >= 4;