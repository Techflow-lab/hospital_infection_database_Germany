-- How many patients get involved in different certain cases
SELECT 
    c.id AS case_id,
    c.infection_type,
    c.status,
    c.ward,
    p.id AS patient_id,
    p.first_name,
    p.last_name,
    i.source_status
FROM 
    cases c
INNER JOIN involves i
  ON c.id = i.case_id
INNER JOIN people p
  ON i.patient_id = p.id
-- WHERE c.id = 22021; 
