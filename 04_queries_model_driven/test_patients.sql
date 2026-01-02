-- The patients who joined at least one test
SELECT
    p.id AS patient_id,
    p.first_name,
    p.last_name,
    c.id AS case_id,
    c.infection_type,
    c.status
FROM 
    people p
JOIN 
    involves i ON p.id = i.patient_id
JOIN 
    cases c ON i.case_id = c.id
WHERE 
EXISTS (
      SELECT 1
      FROM tests t
      WHERE t.patient_id = p.id AND t.case_id = c.id
  )
ORDER BY c.detection_datetime;
