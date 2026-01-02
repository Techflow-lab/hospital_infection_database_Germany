-- sample related information about patients
SELECT
    s.case_id,
    s.storage_id,
    s.tag,
    p.id AS patient_id,
    p.first_name,
    p.last_name
FROM 
    samples s
JOIN 
    sample_patient sp ON s.case_id = sp.case_id AND
    s.storage_id = sp.storage_id
JOIN 
    people p ON sp.patient_id = p.id

   
