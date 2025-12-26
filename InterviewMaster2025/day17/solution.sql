SELECT task_id,
       task_name,
       noise_level,
       (CASE
            WHEN noise_level < 50 THEN 'Calm'
            WHEN noise_level >= 50 THEN 'Chaotic'
           END) AS peaceful
FROM evening_tasks;