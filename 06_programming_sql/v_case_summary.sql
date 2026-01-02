CREATE VIEW v_case_summary AS
SELECT
    c.id AS case_id,
    c.infection_type,
    c.status,
    c.ward,
    c.detection_datetime,
    COUNT(DISTINCT i.patient_id) AS patient_count,
    COUNT(DISTINCT w.doctor_id) AS doctor_count
FROM cases c
LEFT JOIN involves i
  ON c.id = i.case_id
LEFT JOIN works_on w
  ON c.id = w.case_id
GROUP BY
    c.id,
    c.infection_type,
    c.status,
    c.ward,
    c.detection_datetime;

SELECT * FROM v_case_summary WHERE status = 'active';
