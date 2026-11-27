-- Extract: total paid per user for one day.
-- :day is the day being processed, 'YYYY-MM-DD' (UTC).
-- Output columns: user_id, total_cents, payment_count.
SELECT
    p.user_id,
    SUM(p.amount_cents) AS total_cents,
    COUNT(*)            AS payment_count
FROM payments AS p
WHERE p.status = 'completed'
  AND date(p.created_at) = :day
  AND EXISTS (
      SELECT 1
      FROM payment_events AS e
      WHERE e.payment_id = p.payment_id
        AND e.event_type = 'settled'
  )
GROUP BY p.user_id
ORDER BY p.user_id
