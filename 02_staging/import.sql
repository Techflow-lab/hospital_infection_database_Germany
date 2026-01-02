-- ======================================
-- Load all CSV data
-- Single SQL script (single block)
-- ======================================

-- IMPORTANT:
-- Run this file using psql
-- because it uses \copy

-- 1. people
\copy people(
  id,
  first_name,
  last_name,
  phone_number,
  street,
  city,
  zip,
  role,
  department,
  rank,
  date_of_birth,
  ward,
  admission_date,
  discharge_date
)
FROM 'D:\DB_hospital_project\00_docs\people.csv'
WITH (FORMAT csv, HEADER true);

-- 2. cases
\copy cases(
  id,
  infection_type,
  detection_datetime,
  status,
  ward,
  lead_doctor_id
)
FROM 'D:\DB_hospital_project\00_docs\cases.csv'
WITH (FORMAT csv, HEADER true);

-- 3. involves
\copy involves(
  case_id,
  patient_id,
  source_status
)
FROM 'D:\DB_hospital_project\00_docs\involves.csv'
WITH (FORMAT csv, HEADER true);

-- 4. works_on
\copy works_on(
  doctor_id,
  case_id,
  start_date,
  end_date
)
FROM 'D:\DB_hospital_project\00_docs\works_on.csv'
WITH (FORMAT csv, HEADER true);

-- 5. samples
\copy samples(
  case_id,
  storage_id,
  description,
  tag,
  collected_by_doctor_id
)
FROM 'D:\DB_hospital_project\00_docs\samples.csv'
WITH (FORMAT csv, HEADER true);

-- 6. tests
\copy tests(
  case_id,
  doctor_id,
  patient_id,
  ts
)
FROM 'D:\DB_hospital_project\00_docs\tests.csv'
WITH (FORMAT csv, HEADER true);

-- 7. sample_patient
\copy sample_patient(
  case_id,
  storage_id,
  patient_id
)
FROM 'D:\DB_hospital_project\00_docs\sample_patient.csv'
WITH (FORMAT csv, HEADER true);
