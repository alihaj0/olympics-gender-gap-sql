-- =====================================================================
-- Phase 1: Foundational exploration (joins, filtering, MIN, DISTINCT)
-- Oracle SQL
-- =====================================================================

-- 1.1 First recorded year of female participation
SELECT MIN(p.year) AS first_female_year
FROM participation p
JOIN athlete a ON a.fullName = p.athleteName
WHERE a.sex = 'F';

-- 1.2 Female athletes and their sports at Paris 1900
SELECT DISTINCT a.fullName, e.sportName
FROM athlete a
JOIN participation p ON a.fullName = p.athleteName
JOIN event e ON p.eventName = e.eventName
WHERE a.sex = 'F'
  AND p.year = 1900
  AND p.city = 'Paris'
ORDER BY a.fullName, e.sportName;

-- 1.3 Female Athletics events at Amsterdam 1928
SELECT DISTINCT a.sex, e.eventName
FROM athlete a
JOIN participation p ON a.fullName = p.athleteName
JOIN event e ON p.eventName = e.eventName
WHERE a.sex = 'F'
  AND e.sportName = 'Athletics'
  AND p.year = 1928 AND p.city = 'Amsterdam'
ORDER BY e.eventName;

-- 1.4 Delegations with female athletes: Paris 1900 vs Rio 2016
SELECT DISTINCT p.year, p.city, t.noc, t.regionName
FROM athlete a
JOIN participation p ON a.fullName = p.athleteName
JOIN team t ON a.noc = t.noc
WHERE a.sex = 'F'
  AND ((p.year = 1900 AND p.city = 'Paris')
    OR (p.year = 2016 AND p.city = 'Rio de Janeiro'))
ORDER BY p.year, t.regionName, t.noc;
