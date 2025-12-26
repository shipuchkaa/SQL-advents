with goals_count as (SELECT user_id,
                            user_type,
                            COUNT(goal_id) as goals
                     FROM user_goals
                     WHERE goal_status = 'Completed'
                     GROUP BY user_id, user_type)

SELECT user_type, AVG(goals) as avg_goals
FROM goals_count
GROUP BY user_type;