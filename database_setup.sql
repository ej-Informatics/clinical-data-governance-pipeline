-- =========================================================================
-- PROJECT: GOVERNED CLINICAL PATIENT OUTCOMES PIPELINE
-- PURPOSE: Database initialization and secure reporting layer view
-- AUTHOR: Healthcare Data Analyst / MPH Candidate
-- =========================================================================

-- Step 1: Create the raw patient ingestion table
CREATE TABLE public.raw_patient_data (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),       -- Sensitive data (PII)
    patient_age INT,
    partial_postcode VARCHAR(10),
    medical_condition VARCHAR(100),
    admission_date DATE,
    discharge_date DATE,
    length_of_stay INT,
    readmitted BOOLEAN
);

-- Step 2: Insert mock data mimicking a regional hospital system
INSERT INTO public.raw_patient_data VALUES
(1, 'John Doe', 35, 'V94 XXX', 'Diabetes', '2026-05-01', '2026-05-05', 4, TRUE),
(2, 'Jane Smith', 40, 'V94 XXX', 'Oncology', '2026-05-03', '2026-05-10', 7, FALSE),
(3, 'Alex Jones', 50, 'A65 XXX', 'Diabetes', '2026-05-10', '2026-05-12', 2, TRUE),
(4, 'Emily Brown', 65, 'D02 XXX', 'Oncology', '2026-05-15', '2026-05-22', 7, FALSE);

-- Step 3: DATA GOVERNANCE LAYER (The SQL View)
-- Crucial: This abstracts the raw tables and explicitly excludes the 
-- sensitive 'patient_name' column to satisfy GDPR data minimization requirements.
CREATE OR REPLACE VIEW public.v_governed_patient_analytics AS
SELECT 
    patient_id,
    patient_age,
    partial_postcode,
    medical_condition,
    admission_date,
    discharge_date,
    length_of_stay,
    readmitted
FROM public.raw_patient_data;