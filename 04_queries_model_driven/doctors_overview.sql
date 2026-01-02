-- How about the progress of doctors' work
SELECT
    p.id,
    p.first_name,
    p.last_name,
    p.department,
    p.rank,
    w.start_date,
    w.end_date
FROM
    people p 
INNER JOIN 
    works_on w ON p.id = w.doctor_id
INNER JOIN 
    cases c ON c.id = w.case_id