-- Time interval of cases
SELECT id AS case_id,
       ward,
       detection_datetime,
       detection_datetime - LAG(detection_datetime) OVER (PARTITION BY ward ORDER BY detection_datetime) AS days_since_last_case
FROM cases;
-- Count status for wards
SELECT ward,
       COUNT(CASE WHEN status = 'active' THEN 1 END) AS active_cases,
       COUNT(CASE WHEN status = 'resolved' THEN 0 END) AS resolved_cases
FROM cases
GROUP BY ward;
-- Ward risk level
WITH ward_cases AS (
    SELECT ward,
           detection_datetime,
           status,
           COUNT(*) OVER (PARTITION BY ward ORDER BY detection_datetime ROWS BETWEEN 7 PRECEDING AND CURRENT ROW) AS recent_cases
    FROM cases
)
SELECT ward,
       AVG(recent_cases) AS avg_weekly_cases,
       MAX(recent_cases) AS peak_weekly_cases
FROM ward_cases
GROUP BY ward;
