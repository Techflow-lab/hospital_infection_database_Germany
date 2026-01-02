-- Rank doctors by number of cases, department by department
SELECT
    p.id AS doctor_id,
    p.first_name,
    p.last_name,
    p.department,
    COUNT(w.case_id) AS case_count,
    DENSE_RANK() OVER(PARTITION BY p.department ORDER BY COUNT(w.case_id) DESC) AS rank_in_dept
FROM 
    people p
JOIN works_on w ON w.doctor_id = p.id
GROUP BY p.id, p.first_name, p.last_name, p.department
ORDER BY p.department, rank_in_dept;

-- Doctors who worked on cases more than average
SELECT  
    p.id, 
    p.first_name,
    p.last_name,
    COUNT(w.case_id) 
FROM    
    people p
INNER JOIN 
    works_on w ON w.doctor_id = p.id
GROUP BY 
    p.id
HAVING COUNT(w.case_id) > (
    SELECT  
        AVG(case_count)
    FROM (SELECT COUNT(case_id) AS case_count
            FROM works_on
            GROUP BY doctor_id)
)
