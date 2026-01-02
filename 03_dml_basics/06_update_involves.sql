UPDATE involves
SET source_status = 'cleared'
WHERE 
    case_id = 22021 AND
    patient_id = 30000;
    