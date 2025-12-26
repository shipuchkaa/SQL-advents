SELECT subject,
  FIRST_VALUE(score) OVER(
                  PARTITION BY subject
                  ORDER by quiz_date
                  ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS first_score,
  LAST_VALUE(score) OVER(
                  PARTITION by subject
                  ORDER BY quiz_date
                  ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_score
FROM daily_quiz_scores;