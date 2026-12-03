
SELECT p.event_id, p.community_id, p.community_name, p.title, p.description, p.location,
       p.starts_at, p.registration_deadline, p.participant_limit,
       GREATEST(p.participant_limit - (
           SELECT COUNT(*) FROM registration r
           WHERE r.event_id = p.event_id AND r.status = 'confirmed'
       ), 0) AS free_places,
       mine.status AS my_status,
       CASE WHEN mine.status = 'waiting_list' THEN (
           SELECT COUNT(*) FROM registration w
           WHERE w.event_id = p.event_id AND w.status = 'waiting_list'
             AND (w.updated_at, w.registration_id) <= (mine.updated_at, mine.registration_id)
       ) END AS waiting_position
FROM page p
LEFT JOIN registration mine
       ON mine.event_id = p.event_id
      AND mine.student_id = %(student_id)s
      AND mine.status <> 'cancelled'
ORDER BY p.registration_deadline, p.event_id
