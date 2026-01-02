-- The general situaton of each ward
SELECT
    p.ward,
    COUNT(*) AS situation
FROM 
    people p
INNER JOIN 
    involves i ON i.patient_id = p.id
INNER JOIN 
    cases c ON c.id = i.case_id
GROUP BY
    p.ward
ORDER BY
    p.ward ASC