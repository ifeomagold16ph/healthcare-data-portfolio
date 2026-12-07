
-- MySQL 5.7+
-- =====================================================

-- =========================
-- PATIENTS TABLE
-- =========================
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    full_name  VARCHAR(100),
    gender     VARCHAR(10),
    age        INT,
    city       VARCHAR(50)
);

INSERT INTO patients VALUES
(1,  'Amina Yusuf',     'Female', 34, 'Abuja'),
(2,  'John Okafor',     'Male',   45, 'Lagos'),
(3,  'Grace Mwangi',    'Female', 29, 'Nairobi'),   -- Note: Excel version uses Shade Buknor / Abuja
(4,  'Samuel Adeyemi',  'Male',   52, 'Ibadan'),
(5,  'Fatima Bello',    'Female', 41, 'Kano'),
(6,  'David Smith',     'Male',   38, 'Abuja'),
(7,  'Chinedu Eze',     'Male',   27, 'Enugu'),
(8,  'Hauwa Musa',      'Female', 31, 'Kaduna'),
(9,  'Michael Johnson', 'Male',   60, 'Lagos'),
(10, 'Zainab Ali',      'Female', 22, 'Abuja');


-- =========================
-- VISITS TABLE
-- =========================
CR-- =====================================================
-- Eye Health Clinic Database
EATE TABLE visits (
    visit_id   INT PRIMARY KEY,
    patient_id INT,
    visit_date DATE,
    reason     VARCHAR(100),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO visits VALUES
(1,  1, '2025-01-10', 'Blurry vision'),
(2,  2, '2025-01-12', 'Eye pain'),
(3,  3, '2025-01-15', 'Routine check'),
(4,  1, '2025-02-05', 'Follow-up'),
(5,  4, '2025-02-10', 'Cataract screening'),
(6,  5, '2025-02-18', 'Dry eyes'),
(7,  6, '2025-03-01', 'Headache'),
(8,  7, '2025-03-03', 'Routine check'),
(9,  8, '2025-03-10', 'Blurry vision'),
(10, 9, '2025-03-15', 'Glaucoma screening'),
(11, 10,'2025-03-20', 'Routine check'),
(12, 2, '2025-04-01', 'Follow-up'),
(13, 4, '2025-04-05', 'Post-surgery check'),
(14, 6, '2025-04-10', 'Eye strain'),
(15, 5, '2025-04-15', 'Follow-up');


-- =========================
-- DIAGNOSES TABLE
-- =========================
CREATE TABLE diagnoses (
    diagnosis_id INT PRIMARY KEY,
    visit_id     INT,
    diagnosis    VARCHAR(100),
    severity     VARCHAR(20),
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

INSERT INTO diagnoses VALUES
(1,  1,  'Myopia',                      'Mild'),
(2,  2,  'Conjunctivitis',              'Moderate'),
(3,  3,  'Normal',                      'None'),
(4,  4,  'Myopia',                      'Mild'),
(5,  5,  'Cataract',                    'Moderate'),
(6,  6,  'Dry Eye Syndrome',            'Mild'),
(7,  7,  'Migraine-related eye strain', 'Mild'),
(8,  8,  'Normal',                      'None'),
(9,  9,  'Myopia',                      'Severe'),
(10, 10, 'Glaucoma suspect',            'Moderate'),
(11, 11, 'Normal',                      'None'),
(12, 12, 'Conjunctivitis',              'Mild'),
(13, 13, 'Post-surgical review',        'None'),
(14, 14, 'Eye strain',                  'Mild'),
(15, 15, 'Dry Eye Syndrome',            'Mild');


-- =========================
-- PRESCRIPTIONS TABLE
-- =========================
CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    visit_id        INT,
    treatment       VARCHAR(100),
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

INSERT INTO prescriptions VALUES
(1,  1,  'Glasses - -1.50'),
(2,  2,  'Antibiotic eye drops'),
(3,  3,  'No treatment'),
(4,  4,  'Updated glasses - -1.75'),
(5,  5,  'Referral for surgery'),
(6,  6,  'Lubricating drops'),
(7,  7,  'Pain management advice'),
(8,  8,  'No treatment'),
(9,  9,  'Strong prescription glasses - -3.00'),
(10, 10, 'Monitoring + eye drops'),
(11, 11, 'No treatment'),
(12, 12, 'Antibiotic eye drops'),
(13, 13, 'Post-op monitoring'),
(14, 14, 'Blue light glasses'),
(15, 15, 'Lubricating drops');


-- =====================================================
-- ANALYSIS QUERIES
-- =====================================================

-- 1. List of all patient visits with details
SELECT 
    p.full_name,
    p.age,
    p.gender,
    p.city,
    v.visit_date,
    v.reason
FROM patients p
JOIN visits v ON p.patient_id = v.patient_id
ORDER BY v.visit_date;


-- 2. Total number of patients
SELECT COUNT(*) AS total_patients 
FROM patients;


-- 3. Most common diagnoses (with percentage)
SELECT  
    diagnosis,  
    COUNT(*) AS frequency,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM diagnoses), 1) AS percentage
FROM diagnoses
GROUP BY diagnosis
ORDER BY frequency DESC;


-- 4. Patients with multiple visits
SELECT  
    p.full_name,
    p.age,
    p.city,
    COUNT(*) AS visit_count
FROM patients p
JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.patient_id, p.full_name, p.age, p.city
HAVING COUNT(*) > 1
ORDER BY visit_count DESC;


-- 5. Severity distribution
SELECT 
    severity,
    COUNT(*) AS total_cases,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM diagnoses), 1) AS percentage
FROM diagnoses
GROUP BY severity
ORDER BY total_cases DESC;


-- 6. Average age by diagnosis
SELECT 
    d.diagnosis,
    ROUND(AVG(p.age), 1) AS avg_patient_age,
    COUNT(*) AS number_of_cases
FROM diagnoses d
JOIN visits v ON d.visit_id = v.visit_id
JOIN patients p ON v.patient_id = p.patient_id
GROUP BY d.diagnosis
ORDER BY number_of_cases DESC;


-- 7. Visits by city
SELECT 
    p.city,
    COUNT(*) AS total_visits,
    COUNT(DISTINCT p.patient_id) AS unique_patients
FROM patients p
JOIN visits v ON p.patient_id = v.patient_id
GROUP BY p.city
ORDER BY total_visits DESC;
