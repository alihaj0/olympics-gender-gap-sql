-- =====================================================================
-- Phase 3: Advanced comparative analysis (subqueries in SELECT, FROM,
-- WHERE and HAVING; correlated subqueries; relational division)
-- Oracle SQL
-- =====================================================================

-- 3.1 Female and total athletes per edition, including editions with no women
--     (LEFT JOIN + conditional count + correlated scalar subquery in SELECT)
SELECT og.year, og.city,
       COUNT(DISTINCT CASE WHEN a.sex = 'F' THEN p.athleteName END) AS female_athletes,
       (SELECT COUNT(DISTINCT p2.athleteName)
          FROM participation p2
         WHERE p2.year = og.year
           AND p2.city = og.city) AS total_athletes
FROM ogedition og
LEFT JOIN participation p ON p.year = og.year AND p.city = og.city
LEFT JOIN athlete a       ON a.fullName = p.athleteName
GROUP BY og.year, og.city
ORDER BY og.year, og.city;

-- 3.2 Female athletes with 3 or more medal entries (inline view in FROM)
SELECT a.fullName, a.noc, m.medal_entries
FROM athlete a
JOIN (
    SELECT p.athleteName, COUNT(p.medal) AS medal_entries
    FROM participation p
    WHERE p.medal IS NOT NULL
    GROUP BY p.athleteName
    HAVING COUNT(p.medal) >= 3
) m ON m.athleteName = a.fullName
WHERE a.sex = 'F'
ORDER BY m.medal_entries DESC, a.fullName;

-- 3.3 Sports with female participants in every Summer edition since 1996
--     (relational division with double NOT EXISTS)
SELECT s.sportName
FROM sport s
WHERE NOT EXISTS (
    SELECT *
    FROM ogedition og
    WHERE og.season = 'Summer'
      AND og.year >= 1996
      AND NOT EXISTS (
          SELECT *
          FROM participation p
          JOIN athlete a ON a.fullName = p.athleteName
          JOIN event e   ON e.eventName = p.eventName
          WHERE e.sportName = s.sportName
            AND a.sex = 'F'
            AND p.year = og.year
            AND p.city = og.city
      )
)
ORDER BY s.sportName;

-- 3.4 Sports with above-average female medal entries (subquery in HAVING)
SELECT e.sportName, COUNT(p.medal) AS female_medal_entries
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
JOIN event e   ON e.eventName = p.eventName
WHERE a.sex = 'F'
  AND p.medal IS NOT NULL
GROUP BY e.sportName
HAVING COUNT(p.medal) > (
    SELECT COUNT(p2.medal) / NULLIF(COUNT(DISTINCT e2.sportName), 0)
    FROM participation p2
    JOIN athlete a2 ON a2.fullName = p2.athleteName
    JOIN event e2   ON e2.eventName = p2.eventName
    WHERE a2.sex = 'F'
      AND p2.medal IS NOT NULL
)
ORDER BY female_medal_entries DESC;
