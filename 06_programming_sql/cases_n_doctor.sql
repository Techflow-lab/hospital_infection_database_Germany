-- Cases number of specific doctor
CREATE FUNCTION doctor_case_count(p_doctor_id INTEGER)
RETURNS INTEGER AS $$
SELECT COUNT(*)
FROM works_on
WHERE doctor_id = p_doctor_id;
$$ LANGUAGE sql;

SELECT doctor_case_count(18);
