

-- =================================
-- TABLE: people
-- CSV: people.csv
-- role: 1 = doctor, 2 = patient
-- =================================
CREATE TABLE people (
  id INTEGER PRIMARY KEY CHECK (id > 0),
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  street TEXT NOT NULL,
  city TEXT NOT NULL,
  zip TEXT NOT NULL,
  role INTEGER NOT NULL CHECK (role IN (1, 2)),

  -- doctor attributes
  department TEXT,
  rank TEXT CHECK (rank IN ('Assistant', 'Senior', 'Chief')),

  -- patient attributes
  date_of_birth DATE,
  ward TEXT,
  admission_date DATE,
  discharge_date DATE
);

-- =================================
-- TABLE: cases
-- CSV: cases.csv
-- Each case has one lead doctor
-- =================================
CREATE TABLE cases (
  id INTEGER PRIMARY KEY CHECK (id > 0),
  infection_type TEXT NOT NULL,
  detection_datetime TIMESTAMP NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('active', 'resolved')),
  ward TEXT NOT NULL,
  lead_doctor_id INTEGER NOT NULL,

  FOREIGN KEY (lead_doctor_id)
    REFERENCES people(id)
);

-- =================================
-- TABLE: involves
-- CSV: involves.csv
-- Case – Patient relationship
-- =================================
CREATE TABLE involves (
  case_id INTEGER NOT NULL,
  patient_id INTEGER NOT NULL,
  source_status TEXT NOT NULL CHECK (source_status IN ('active', 'cleared')),

  PRIMARY KEY (case_id, patient_id),

  FOREIGN KEY (case_id)
    REFERENCES cases(id),
  FOREIGN KEY (patient_id)
    REFERENCES people(id)
);

-- =================================
-- TABLE: works_on
-- CSV: works_on.csv
-- Doctors working on cases
-- =================================
CREATE TABLE works_on (
  doctor_id INTEGER NOT NULL,
  case_id INTEGER NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,

  PRIMARY KEY (doctor_id, case_id, start_date),

  FOREIGN KEY (doctor_id)
    REFERENCES people(id),
  FOREIGN KEY (case_id)
    REFERENCES cases(id),

  CHECK (end_date IS NULL OR end_date >= start_date)
);

-- =================================
-- TABLE: tests
-- CSV: tests.csv
-- Tests performed for patients
-- =================================
CREATE TABLE tests (
  case_id INTEGER NOT NULL,
  doctor_id INTEGER NOT NULL,
  patient_id INTEGER NOT NULL,
  ts TIMESTAMP NOT NULL,

  PRIMARY KEY (case_id, doctor_id, patient_id, ts),

  FOREIGN KEY (case_id)
    REFERENCES cases(id),
  FOREIGN KEY (doctor_id)
    REFERENCES people(id),
  FOREIGN KEY (patient_id)
    REFERENCES people(id)
);

-- =================================
-- TABLE: samples
-- CSV: samples.csv
-- Samples collected in cases
-- =================================
CREATE TABLE samples (
  case_id INTEGER NOT NULL,
  storage_id INTEGER NOT NULL,
  description TEXT NOT NULL,
  tag TEXT NOT NULL CHECK (
    tag IN (
      'surface swab',
      'blood test',
      'air sample',
      'unclassified'
    )
  ),
  collected_by_doctor_id INTEGER NOT NULL,

  PRIMARY KEY (case_id, storage_id),

  FOREIGN KEY (case_id)
    REFERENCES cases(id),
  FOREIGN KEY (collected_by_doctor_id)
    REFERENCES people(id)
);

-- =================================
-- TABLE: sample_patient
-- CSV: sample_patient.csv
-- Sample – Patient relationship
-- =================================
CREATE TABLE sample_patient (
  case_id INTEGER NOT NULL,
  storage_id INTEGER NOT NULL,
  patient_id INTEGER NOT NULL,

  PRIMARY KEY (case_id, storage_id, patient_id),

  FOREIGN KEY (case_id, storage_id)
    REFERENCES samples(case_id, storage_id),
  FOREIGN KEY (patient_id)
    REFERENCES people(id)
);

