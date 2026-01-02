-- All doctors who work more than the average of same department
SELECT p.id, p.first_name, p.last_name, p.department, COUNT(w.case_id) AS work_count
FROM people p
JOIN works_on w ON p.id = w.doctor_id
WHERE p.role = 1
GROUP BY p.id, p.first_name, p.last_name, p.department
HAVING COUNT(w.case_id) > (
    SELECT AVG(work_count)
    FROM (
        SELECT COUNT(*) AS work_count
        FROM works_on w2
        JOIN people p2 ON w2.doctor_id = p2.id
        WHERE p2.role = 1 AND p2.department = p.department
        GROUP BY p2.id
    ) AS dept_counts
);

