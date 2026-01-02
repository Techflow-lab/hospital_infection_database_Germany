CREATE FUNCTION avg_patient_stay_days()
RETURNS NUMERIC AS $$
SELECT
    AVG(
        COALESCE(discharge_date, CURRENT_DATE) - admission_date
    )
FROM people
WHERE role = 2;
$$ LANGUAGE sql;


SELECT avg_patient_stay_days();
