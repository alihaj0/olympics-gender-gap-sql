-- =====================================================================
-- Data-quality check and summary queries
-- Oracle SQL
-- =====================================================================

-- Anomaly: athletes recorded as female linked to events labelled "Athletics Men..."
SELECT p.year, p.city, a.fullName, e.eventName, a.sex
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
JOIN event e   ON e.eventName = p.eventName
WHERE e.sportName = 'Athletics'
  AND e.eventName LIKE 'Athletics Men%'
  AND a.sex = 'F'
ORDER BY p.year, p.city;

-- Summary A: female headcount and share, Paris 1900 vs Rio 2016
SELECT p.year, p.city,
       COUNT(DISTINCT CASE WHEN a.sex = 'F' THEN p.athleteName END) AS female_athletes,
       COUNT(DISTINCT p.athleteName) AS total_athletes,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN a.sex = 'F' THEN p.athleteName END)
             / COUNT(DISTINCT p.athleteName), 2) AS female_pct
FROM participation p
LEFT JOIN athlete a ON a.fullName = p.athleteName
WHERE (p.year = 1900 AND p.city = 'Paris')
   OR (p.year = 2016 AND p.city = 'Rio de Janeiro')
GROUP BY p.year, p.city
ORDER BY p.year;

-- Summary B: distinct events by sex, Paris 1900 vs Rio 2016
SELECT p.year, p.city,
       COUNT(DISTINCT CASE WHEN a.sex = 'F' THEN p.eventName END) AS female_events,
       COUNT(DISTINCT CASE WHEN a.sex = 'M' THEN p.eventName END) AS male_events
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
WHERE (p.year = 1900 AND p.city = 'Paris')
   OR (p.year = 2016 AND p.city = 'Rio de Janeiro')
GROUP BY p.year, p.city
ORDER BY p.year;
