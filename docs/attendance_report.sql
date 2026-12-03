-- ============================================================
-- Qatys — attendance report (Week 13, FR-06 / FR-07)
-- Owner: Taubay Laila (Data & Database)
--
-- Same numbers as /admin → Analytics for a moderator (union@kbtu.kz):
-- only published events that have already ended.
-- End = ends_at, or starts_at + 2 hours when ends_at is empty.
-- Registered = confirmed. Attended = confirmed and checked in.
-- No-show % = 100 * (registered - attended) / registered, one decimal.
-- Average rating = sum of ratings / count, two decimals (same as the page).
--
-- Fresh seed: Python meetup 5 / 4 / 20% / 3 ratings / 4.33
--             LinkedIn profile workshop 3 / 3 / 0% / 2 ratings / 4.00
-- ============================================================

-- Per event that ended.
WITH ended AS (
    SELECT e.event_id,
           e.title,
           c.community_id,
           c.name AS community,
           e.starts_at,
           COALESCE(e.ends_at, e.starts_at + INTERVAL '2 hours') AS ends_at,
           (SELECT COUNT(*) FROM registration r
            WHERE r.event_id = e.event_id AND r.status = 'confirmed') AS registered,
           (SELECT COUNT(*) FROM registration r
            WHERE r.event_id = e.event_id AND r.status = 'confirmed'
              AND r.checked_in_at IS NOT NULL) AS attended,
           (SELECT COUNT(*) FROM event_feedback f
            WHERE f.event_id = e.event_id) AS ratings,
           (SELECT COALESCE(SUM(f.rating), 0) FROM event_feedback f
            WHERE f.event_id = e.event_id) AS rating_sum
    FROM event e
    JOIN community c ON c.community_id = e.community_id
    WHERE e.status = 'published'
      AND e.deleted_at IS NULL
      AND COALESCE(e.ends_at, e.starts_at + INTERVAL '2 hours') <= NOW()
)
SELECT event_id, title, community, starts_at, ends_at,
       registered, attended,
       registered - attended AS no_show,
       ROUND(100.0 * (registered - attended) / NULLIF(registered, 0), 1) AS no_show_pct,
       ratings,
       ROUND(rating_sum::numeric / NULLIF(ratings, 0), 2) AS average_rating
FROM ended
ORDER BY starts_at DESC, event_id DESC;

-- The same totals per community (only events that ended).
WITH ended AS (
    SELECT c.community_id,
           c.name AS community,
           (SELECT COUNT(*) FROM registration r
            WHERE r.event_id = e.event_id AND r.status = 'confirmed') AS registered,
           (SELECT COUNT(*) FROM registration r
            WHERE r.event_id = e.event_id AND r.status = 'confirmed'
              AND r.checked_in_at IS NOT NULL) AS attended,
           (SELECT COUNT(*) FROM event_feedback f
            WHERE f.event_id = e.event_id) AS ratings,
           (SELECT COALESCE(SUM(f.rating), 0) FROM event_feedback f
            WHERE f.event_id = e.event_id) AS rating_sum
    FROM event e
    JOIN community c ON c.community_id = e.community_id
    WHERE e.status = 'published'
      AND e.deleted_at IS NULL
      AND COALESCE(e.ends_at, e.starts_at + INTERVAL '2 hours') <= NOW()
)
SELECT community_id, community,
       COUNT(*) AS finished_events,
       SUM(registered) AS registered,
       SUM(attended) AS attended,
       SUM(registered - attended) AS no_show,
       ROUND(100.0 * SUM(registered - attended) / NULLIF(SUM(registered), 0), 1) AS no_show_pct,
       SUM(ratings) AS ratings,
       ROUND(SUM(rating_sum)::numeric / NULLIF(SUM(ratings), 0), 2) AS average_rating
FROM ended
GROUP BY community_id, community
ORDER BY community;
