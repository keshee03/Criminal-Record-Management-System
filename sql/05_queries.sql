-- Analytical queries demonstrating joins, subqueries, aggregation and views.

-- 1. Criminals and their prison assignments
SELECT *
FROM v_prison_assignments
ORDER BY criminal_name;

-- 2. Cases with assigned officers
SELECT case_id, criminal_name, court_name, verdict, officer_name, station
FROM v_case_overview
ORDER BY case_id;

-- 3. Offences linked to criminals
SELECT o.offence_id,
       o.crime_type,
       cr.name AS criminal_name,
       o.location,
       o.date_of_offence
FROM Offence o
JOIN Criminal cr ON cr.criminal_id = o.criminal_id
ORDER BY o.date_of_offence DESC;

-- 4. Witnesses associated with cases
SELECT c.case_id, w.name AS witness_name, w.statement
FROM Witnesses w
JOIN Cases c ON c.case_id = w.case_id
ORDER BY c.case_id;

-- 5. Evidence associated with cases
SELECT e.case_id, e.evidence_type, e.description
FROM Evidences e
ORDER BY e.case_id;

-- 6. Aggregate: number of cases per criminal
SELECT cr.criminal_id, cr.name,
       COUNT(c.case_id) AS total_cases
FROM Criminal cr
LEFT JOIN Cases c ON c.criminal_id = cr.criminal_id
GROUP BY cr.criminal_id, cr.name
ORDER BY total_cases DESC, cr.criminal_id;

-- 7. Subquery: criminals with at least one guilty case
SELECT name
FROM Criminal
WHERE criminal_id IN (
    SELECT criminal_id
    FROM Cases
    WHERE verdict = 'Guilty'
);

-- 8. Subquery: cases with evidence
SELECT case_id, court_name
FROM Cases
WHERE case_id IN (
    SELECT DISTINCT case_id
    FROM Evidences
);

-- 9. Cases with more than one related record type
SELECT c.case_id, c.court_name,
       (SELECT COUNT(*) FROM Witnesses w WHERE w.case_id = c.case_id) AS witness_count,
       (SELECT COUNT(*) FROM Evidences e WHERE e.case_id = c.case_id) AS evidence_count
FROM Cases c
ORDER BY c.case_id;

-- 10. Demonstrate user-defined functions
SELECT name, get_criminal_age(criminal_id) AS age,
       count_cases_for_criminal(criminal_id) AS total_cases
FROM Criminal
ORDER BY criminal_id;

-- 11. Audit history
SELECT * FROM case_audit_log ORDER BY added_on DESC;
SELECT * FROM sentence_log ORDER BY changed_on DESC;
SELECT * FROM officer_deletion_log ORDER BY deleted_on DESC;
