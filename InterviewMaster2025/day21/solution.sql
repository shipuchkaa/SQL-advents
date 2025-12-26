SELECT log_date,
       sum(stories_shared) over(
                        ORDER BY log_date
                        ROWS BETWEEN UNBOUNDED PRECEDING and CURRENT ROW
  ) as total_stories
FROM story_log;