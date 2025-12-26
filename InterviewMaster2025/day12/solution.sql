with amount_m as (
  SELECT user_id,
    user_name,
    date(sent_at) as dt,
    COUNT(message_id) OVER(PARTITION BY user_id, DATE(sent_at)) as cnt
  FROM npn_users as users
  INNER JOIN npn_messages as m ON users.user_id = m.sender_id
),
ranked as (
  SELECT user_id,
    user_name,
    dt,
    cnt,
    RANK() OVER(PARTITION BY dt ORDER BY cnt DESC) as rnk
  FROM amount_m
)

SELECT user_id, user_name, dt, cnt FROM ranked
WHERE rnk = 1;