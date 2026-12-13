-- =====================================================================
-- Phase 2: Longitudinal aggregation (multi-table joins, GROUP BY)
-- Oracle SQL
-- =====================================================================

-- 2.1 Athlete headcount by sex across Summer editions
SELECT p.year, p.city, a.sex, COUNT(DISTINCT a.fullName) AS total_athletes
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
JOIN ogedition og ON og.year = p.year
                 AND og.city = p.city
WHERE og.season = 'Summer'
GROUP BY p.year, p.city, a.sex
ORDER BY p.year, a.sex;

-- 2.2 Distinct events with female vs male participation per edition
SELECT p.year, p.city, a.sex, COUNT(DISTINCT p.eventName) AS distinct_events
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
WHERE a.sex IN ('F', 'M')
GROUP BY p.year, p.city, a.sex
ORDER BY p.year, a.sex;

-- 2.3 Female medal-winning entries per edition
SELECT p.year, p.city, COUNT(p.medal) AS female_medal_entries
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
WHERE a.sex = 'F'
  AND p.medal IS NOT NULL
GROUP BY p.year, p.city
ORDER BY p.year;

-- 2.4 Top 10 regions by female medal-winning entries
SELECT t.regionName, COUNT(p.medal) AS female_medal_entries
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
JOIN team t ON t.noc = a.noc
WHERE a.sex = 'F'
  AND p.medal IS NOT NULL
GROUP BY t.regionName
ORDER BY female_medal_entries DESC, t.regionName
FETCH FIRST 10 ROWS ONLY;
