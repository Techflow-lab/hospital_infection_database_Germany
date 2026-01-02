-- Drop Child Tables first (Tables with Foreign Keys)
DROP TABLE IF EXISTS infected;
DROP TABLE IF EXISTS sample;
DROP TABLE IF EXISTS test; -- (If you created this one)
DROP TABLE IF EXISTS infection_case;

-- Drop Sub-class Tables next
DROP TABLE IF EXISTS doctor;
DROP TABLE IF EXISTS patient;

-- Drop Parent Table last
DROP TABLE IF EXISTS people;
-- TABLE: people
CREATE TABLE people(
    id INTEGER PRIMARY KEY CHECK (id > 0), 
    first_name TEXT NOT NULL, 
    last_name TEXT NOT NULL,
    phone_number TEXT NOT NULL, 
    stree TEXT NOT NULL, 
    city TEXT NOT NULL, 
    zip TEXT NOT NULL, 
    role INTEGER NOT NULL CHECK (role IN (1, 2)), 
    department TEXT,
    rank TEXT CHECK (rank IN ('Assistant', 'Senior' , 'Chief')), 
    date_of_birth DATE,
    ward TEXT, 
    admission_date DATE, 
    dis charge_date DATE
);

-- TABLE: cases
CREATE TABLE cases (
    id INTEGER PRIMARY KEY CHECK (id > 0),
    infection_type TEXT NOT NULL, 
    detection_datetime TIMESTAMP NOT NULL, 
    status TEXT NOT NULL CHECK (status IN ('active', 'resolved')), 
    ward TEXT NOT NULL, 
    lead_doctor_id INTEGER NOT NULL, 

    FOREIGN KEY (lead_doctor_id) REFERENCES people(id)
); 

-- TABLE: involves
CREATE TABLE involves (
    case_id INTEGER NOT NULL, 
    patient_id INTEGER NOT NULL, 
    source_status TEXT NOT NULL CHECK(source_status IN ('active', 'cleared')), 
    
    PRIMARY KEY (case_id, patient_id), 
    FOREIGN KEY (case_id) REFERENCES cases(id), 
    FOREIGN KEY (patient_id) REFERENCES people(id)
);

-- TABLE: works_on
CREATE TABLE works_on (
    doctor_id INTEGER NOT NULL, 
    case_id INTEGER NOT NULL, 
    start_date DATE NOT NULL, 
    end_date DATE, 

    PRIMARY KEY (doctor_id, case_id, start_date),
    FOREIGN KEY (doctor_id) REFERENCES people(id), 
    FOREIGN KEY (case_id) REFERENCES cases(id), 
    CHECK (end_date IS NULL OR end_date >= start_date)
);

-- TABLE: tests
CREATE TABLE tests (
    case_id INTEGER NOT NULL, 
    doctor_id INTEGER NOT NULL, 
    patient_id INTEGER NOT NULL, 
    ts TIMESTAMP NOT NULL,

    PRIMARY KEY (case_id, doctor_id, patient_id, ts),
    FOREIGN KEY (case_id) REFERENCES cases(id), 
    FOREIGN KEY (doctor_id) REFERENCES people(id), 
    FOREIGN KEY (patient_id) REFERENCES people(id)
);

-- TABLE: samples
CREATE TABLE samples(
    case_id INTEGER NOT NULL, 
    storage_id INTEGER NOT NULL, 
    description TEXT NOT NULL, 
    tag TEXT NOT NULL CHECK (tag in ('surface swab', 'blood test', 'air sample', 'unclassified')), 
    collected_by_doctor_id INTEGER NOT NULL, 

    PRIMARY KEY (case_id, storage_id), 
    FOREIGN KEY (case_id) REFERENCES cases(id), 
    FOREIGN KEY (collected_by_doctor_id) REFERENCES people(id)
);

-- TABLE sample_patient
CREATE TABLE sample_patient(
    case_id INTEGER NOT NULL, 
    storage_id INTEGER NOT NULL, 
    paient_id INTEGER NOT NULL, 

    PRIMARY KEY (case_id, storage_id, patient_id), 
    FOREIGN KEY (case_id, storage_id) REFERENCES samples(case_id, storage_id), 
    FOREIGN KEY (patient_id) REFERENCES people(id)
);