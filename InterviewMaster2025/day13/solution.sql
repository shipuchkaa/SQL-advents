SELECT record_id, child_name, behavior_score
FROM behavior_scores
WHERE behavior_score = (SELECT max(behavior_score) FROM behavior_scores)
   OR behavior_score = (SELECT min(behavior_score) FROM behavior_scores)