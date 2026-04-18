CREATE DATABASE hospital_analytics;
USE hospital_analytics;

-- 1. Patients
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    blood_group VARCHAR(5),
    city VARCHAR(50),
    phone VARCHAR(15),
    registered_on DATE DEFAULT (CURRENT_DATE)
);

-- 2. Doctors
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(80),
    experience_years INT,
    department VARCHAR(60),
    email VARCHAR(100)
);

-- 3. Appointments
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status ENUM('Scheduled', 'Completed', 'Cancelled', 'No-Show'),
    notes TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- 4. Diagnoses
CREATE TABLE diagnoses (
    diagnosis_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    icd_code VARCHAR(10),
    diagnosis_name VARCHAR(150),
    severity ENUM('Mild', 'Moderate', 'Severe'),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- 5. Prescriptions
CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    medicine_name VARCHAR(100),
    dosage VARCHAR(50),
    duration_days INT,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- 6. Billing
CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    consultation_fee DECIMAL(10,2),
    medicine_cost DECIMAL(10,2),
    lab_charges DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_status ENUM('Paid', 'Pending', 'Insurance'),
    payment_date DATE,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
INSERT INTO patients (full_name, dob, gender, blood_group, city, phone, registered_on) VALUES
('Arjun Sharma',       '1990-03-15', 'Male',   'O+',  'Chennai',    '9841001001', '2023-01-10'),
('Priya Nair',         '1985-07-22', 'Female', 'A+',  'Coimbatore', '9841001002', '2023-01-15'),
('Ravi Kumar',         '1978-11-05', 'Male',   'B+',  'Madurai',    '9841001003', '2023-02-03'),
('Deepa Menon',        '1995-04-18', 'Female', 'AB+', 'Chennai',    '9841001004', '2023-02-14'),
('Karthik Raj',        '1982-09-30', 'Male',   'O-',  'Salem',      '9841001005', '2023-03-01'),
('Sathya Prabhu',      '1970-12-12', 'Male',   'A-',  'Trichy',     '9841001006', '2023-03-20'),
('Meena Sundaram',     '1993-06-25', 'Female', 'B-',  'Chennai',    '9841001007', '2023-04-05'),
('Vijay Anand',        '1988-01-08', 'Male',   'O+',  'Coimbatore', '9841001008', '2023-04-22'),
('Lakshmi Iyer',       '1975-08-17', 'Female', 'A+',  'Madurai',    '9841001009', '2023-05-10'),
('Suresh Babu',        '1965-02-28', 'Male',   'B+',  'Chennai',    '9841001010', '2023-05-18'),
('Anitha Krishnan',    '1998-10-14', 'Female', 'AB-', 'Salem',      '9841001011', '2023-06-01'),
('Manoj Pillai',       '1983-05-03', 'Male',   'O+',  'Trichy',     '9841001012', '2023-06-15'),
('Rekha Venkat',       '1991-12-29', 'Female', 'A+',  'Chennai',    '9841001013', '2023-07-04'),
('Dinesh Murugan',     '1976-07-11', 'Male',   'B+',  'Coimbatore', '9841001014', '2023-07-19'),
('Kavitha Rajan',      '1987-03-22', 'Female', 'O-',  'Madurai',    '9841001015', '2023-08-02'),
('Balamurugan S',      '1969-09-16', 'Male',   'A-',  'Chennai',    '9841001016', '2023-08-25'),
('Saranya Devi',       '1996-01-30', 'Female', 'B+',  'Salem',      '9841001017', '2023-09-10'),
('Ganesh Pandi',       '1980-06-07', 'Male',   'O+',  'Trichy',     '9841001018', '2023-09-28'),
('Nithya Ramesh',      '1994-11-20', 'Female', 'AB+', 'Chennai',    '9841001019', '2023-10-05'),
('Senthil Nathan',     '1972-04-14', 'Male',   'A+',  'Coimbatore', '9841001020', '2023-10-22'),
('Padmavathi T',       '1963-08-09', 'Female', 'B-',  'Madurai',    '9841001021', '2023-11-08'),
('Arun Selvam',        '1989-02-17', 'Male',   'O+',  'Chennai',    '9841001022', '2023-11-20'),
('Geetha Balaji',      '1997-07-25', 'Female', 'A+',  'Salem',      '9841001023', '2023-12-01'),
('Murugesan K',        '1974-10-31', 'Male',   'B+',  'Trichy',     '9841001024', '2023-12-18'),
('Valli Saravanan',    '1986-05-13', 'Female', 'O-',  'Chennai',    '9841001025', '2024-01-06'),
('Praveen Chandran',   '1992-03-04', 'Male',   'AB+', 'Coimbatore', '9841001026', '2024-01-22'),
('Kamala Durai',       '1968-12-23', 'Female', 'A+',  'Madurai',    '9841001027', '2024-02-10'),
('Subramanian R',      '1977-06-18', 'Male',   'B+',  'Chennai',    '9841001028', '2024-02-25'),
('Pavithra Suresh',    '1999-09-05', 'Female', 'O+',  'Salem',      '9841001029', '2024-03-14'),
('Elumalai P',         '1960-01-27', 'Male',   'A-',  'Trichy',     '9841001030', '2024-03-30'),
('Soundarya M',        '1995-08-12', 'Female', 'B+',  'Chennai',    '9841001031', '2024-04-08'),
('Vinoth Kumar',       '1984-04-20', 'Male',   'O+',  'Coimbatore', '9841001032', '2024-04-24'),
('Hemalatha N',        '1971-11-06', 'Female', 'AB+', 'Madurai',    '9841001033', '2024-05-12'),
('Chandrasekaran V',   '1979-07-02', 'Male',   'A+',  'Chennai',    '9841001034', '2024-05-28'),
('Revathi Gopal',      '1993-02-14', 'Female', 'B-',  'Salem',      '9841001035', '2024-06-15'),
('Palani Vel',         '1967-10-22', 'Male',   'O-',  'Trichy',     '9841001036', '2024-06-30'),
('Anusha Prakash',     '1990-05-08', 'Female', 'A+',  'Chennai',    '9841001037', '2024-07-10'),
('Tamilselvan B',      '1981-01-15', 'Male',   'B+',  'Coimbatore', '9841001038', '2024-07-25'),
('Mythili Srinivas',   '1988-09-28', 'Female', 'O+',  'Madurai',    '9841001039', '2024-08-08'),
('Govindasamy N',      '1973-03-11', 'Male',   'AB-', 'Chennai',    '9841001040', '2024-08-22'),
('Vasantha Kumari',    '1962-07-17', 'Female', 'A+',  'Salem',      '9841001041', '2024-09-05'),
('Prakash Ravi',       '1985-12-30', 'Male',   'B+',  'Trichy',     '9841001042', '2024-09-18'),
('Indira Doss',        '1976-05-24', 'Female', 'O+',  'Chennai',    '9841001043', '2024-10-02'),
('Hariharan M',        '1991-10-09', 'Male',   'A-',  'Coimbatore', '9841001044', '2024-10-17'),
('Bharathi Vel',       '1983-06-16', 'Female', 'B+',  'Madurai',    '9841001045', '2024-11-01'),
('Ramachandran S',     '1958-02-04', 'Male',   'O+',  'Chennai',    '9841001046', '2024-11-15'),
('Usha Natarajan',     '1997-08-22', 'Female', 'AB+', 'Salem',      '9841001047', '2024-12-01'),
('Selvakumar D',       '1969-04-10', 'Male',   'A+',  'Trichy',     '9841001048', '2024-12-12'),
('Nandhini Raj',       '1994-01-18', 'Female', 'B+',  'Chennai',    '9841001049', '2025-01-05'),
('Muthukumar P',       '1975-11-03', 'Male',   'O-',  'Coimbatore', '9841001050', '2025-01-20');
 
 
INSERT INTO doctors (full_name, specialization, experience_years, department, email) VALUES
('Dr. Suresh Annamalai',  'Cardiologist',        18, 'Cardiology',      'suresh.a@hospital.com'),
('Dr. Priya Venkatesh',   'Cardiologist',        12, 'Cardiology',      'priya.v@hospital.com'),
('Dr. Ramesh Nair',       'General Physician',   22, 'General Medicine', 'ramesh.n@hospital.com'),
('Dr. Kavitha Mohan',     'General Physician',   15, 'General Medicine', 'kavitha.m@hospital.com'),
('Dr. Arulkumar S',       'Neurologist',         20, 'Neurology',        'arulkumar@hospital.com'),
('Dr. Divya Krishnan',    'Neurologist',         10, 'Neurology',        'divya.k@hospital.com'),
('Dr. Balaji Rajan',      'Orthopedician',       17, 'Orthopedics',      'balaji.r@hospital.com'),
('Dr. Nalini Subramanian','Orthopedician',       13, 'Orthopedics',      'nalini.s@hospital.com'),
('Dr. Senthil Ganesh',    'Diabetologist',       14, 'Endocrinology',    'senthil.g@hospital.com'),
('Dr. Meenakshi Iyer',    'Diabetologist',        9, 'Endocrinology',    'meenakshi.i@hospital.com'),
('Dr. Vijayakumar T',     'Pulmonologist',       16, 'Pulmonology',      'vijayakumar@hospital.com'),
('Dr. Saranya Palani',    'Pulmonologist',        8, 'Pulmonology',      'saranya.p@hospital.com'),
('Dr. Gnanamurthy K',     'Gastroenterologist',  21, 'Gastroenterology', 'gnanamurthy@hospital.com'),
('Dr. Anand Selvam',      'Dermatologist',       11, 'Dermatology',      'anand.s@hospital.com'),
('Dr. Deepika Ravi',      'Pediatrician',        13, 'Pediatrics',       'deepika.r@hospital.com');
 
 INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, status, notes) VALUES
(1,  1, '2023-02-10', '09:00:00', 'Completed',  'Routine cardiac checkup'),
(2,  3, '2023-02-14', '10:30:00', 'Completed',  'Fever and fatigue'),
(3,  7, '2023-03-05', '11:00:00', 'Completed',  'Knee pain assessment'),
(4,  9, '2023-03-12', '09:30:00', 'Completed',  'Blood sugar management'),
(5,  5, '2023-03-22', '14:00:00', 'Completed',  'Headache and dizziness'),
(6,  11,'2023-04-01', '10:00:00', 'Completed',  'Cough and breathlessness'),
(7,  1, '2023-04-08', '09:00:00', 'Completed',  'Chest pain evaluation'),
(8,  3, '2023-04-15', '11:30:00', 'Completed',  'General wellness'),
(9,  13,'2023-04-22', '10:00:00', 'Completed',  'Stomach pain and acidity'),
(10, 9, '2023-05-02', '09:00:00', 'Completed',  'Diabetes follow-up'),
(11, 14,'2023-05-10', '15:00:00', 'Completed',  'Skin rash evaluation'),
(12, 5, '2023-05-18', '10:30:00', 'Completed',  'Migraine consultation'),
(13, 3, '2023-06-01', '09:30:00', 'Completed',  'Seasonal flu'),
(14, 7, '2023-06-12', '11:00:00', 'Completed',  'Back pain'),
(15, 1, '2023-06-20', '09:00:00', 'Completed',  'Hypertension review'),
(16, 9, '2023-07-05', '10:00:00', 'Completed',  'HbA1c follow-up'),
(17, 11,'2023-07-14', '14:30:00', 'Completed',  'Asthma management'),
(18, 5, '2023-07-22', '09:30:00', 'Completed',  'Nerve pain in leg'),
(19, 3, '2023-08-02', '11:00:00', 'Completed',  'Vomiting and dehydration'),
(20, 13,'2023-08-10', '10:30:00', 'Completed',  'IBS flare-up'),
(21, 14,'2023-08-18', '15:00:00', 'Completed',  'Acne and eczema'),
(22, 7, '2023-08-28', '09:00:00', 'Completed',  'Sports injury'),
(23, 1, '2023-09-04', '10:00:00', 'Completed',  'Palpitations'),
(24, 9, '2023-09-12', '11:00:00', 'Completed',  'Type 2 diabetes review'),
(25, 5, '2023-09-20', '09:30:00', 'Completed',  'Vertigo'),
(26, 3, '2023-09-28', '10:30:00', 'Completed',  'Cold and cough'),
(27, 11,'2023-10-06', '14:00:00', 'Completed',  'Wheezing'),
(28, 7, '2023-10-14', '09:00:00', 'Completed',  'Fracture review'),
(29, 13,'2023-10-22', '11:30:00', 'Completed',  'Constipation and bloating'),
(30, 9, '2023-10-30', '10:00:00', 'Completed',  'Insulin dosage adjustment'),
(31, 1, '2023-11-07', '09:00:00', 'Completed',  'Post angioplasty review'),
(32, 5, '2023-11-15', '10:30:00', 'Completed',  'Seizure history review'),
(33, 14,'2023-11-22', '15:00:00', 'Completed',  'Psoriasis'),
(34, 3, '2023-11-30', '09:30:00', 'Completed',  'Typhoid fever'),
(35, 7, '2023-12-08', '11:00:00', 'Completed',  'Joint replacement consult'),
(36, 11,'2023-12-16', '14:30:00', 'Completed',  'COPD management'),
(37, 9, '2023-12-22', '10:00:00', 'Completed',  'Fasting glucose check'),
(38, 1, '2024-01-05', '09:00:00', 'Completed',  'Echo cardiogram review'),
(39, 13,'2024-01-12', '11:00:00', 'Completed',  'Gastritis'),
(40, 5, '2024-01-19', '09:30:00', 'Completed',  'Memory concern'),
(41, 3, '2024-01-26', '10:30:00', 'Completed',  'Malaria follow-up'),
(42, 7, '2024-02-02', '09:00:00', 'Completed',  'Knee replacement pre-op'),
(43, 9, '2024-02-09', '11:30:00', 'Completed',  'Insulin pump review'),
(44, 1, '2024-02-16', '10:00:00', 'Completed',  'Blood pressure control'),
(45, 11,'2024-02-23', '14:00:00', 'Completed',  'Lung function test review'),
(46, 14,'2024-03-02', '15:30:00', 'Completed',  'Fungal infection'),
(47, 5, '2024-03-09', '09:00:00', 'Completed',  'Parkinson checkup'),
(48, 3, '2024-03-16', '10:30:00', 'Completed',  'Urinary infection'),
(49, 13,'2024-03-23', '11:00:00', 'Completed',  'Ulcer management'),
(50, 9, '2024-03-30', '09:30:00', 'Completed',  'Annual diabetes review'),
(1,  2, '2024-04-06', '10:00:00', 'Completed',  'Second opinion cardiac'),
(2,  4, '2024-04-13', '09:30:00', 'Completed',  'Anaemia follow-up'),
(3,  8, '2024-04-20', '11:00:00', 'Completed',  'Physiotherapy consult'),
(4,  10,'2024-04-27', '10:30:00', 'Completed',  'Thyroid and sugar'),
(5,  6, '2024-05-04', '09:00:00', 'Completed',  'EEG report review'),
(6,  12,'2024-05-11', '14:30:00', 'Completed',  'Sleep apnea concern'),
(7,  2, '2024-05-18', '10:00:00', 'Completed',  'Angina episode'),
(8,  4, '2024-05-25', '09:30:00', 'Completed',  'Vitamin deficiency'),
(9,  13,'2024-06-01', '11:30:00', 'Completed',  'Liver function test review'),
(10, 10,'2024-06-08', '10:00:00', 'Completed',  'Thyroid nodule checkup'),
(11, 14,'2024-06-15', '15:00:00', 'Completed',  'Dermatitis recurrence'),
(12, 6, '2024-06-22', '09:00:00', 'Completed',  'Epilepsy management'),
(13, 4, '2024-06-29', '10:30:00', 'Completed',  'Post COVID fatigue'),
(14, 8, '2024-07-06', '11:00:00', 'Completed',  'Spinal disc evaluation'),
(15, 2, '2024-07-13', '09:30:00', 'Completed',  'Cholesterol levels'),
(16, 10,'2024-07-20', '10:00:00', 'Completed',  'Glucose tolerance test'),
(17, 12,'2024-07-27', '14:30:00', 'Completed',  'Inhaler technique review'),
(18, 6, '2024-08-03', '09:00:00', 'Completed',  'Peripheral neuropathy'),
(19, 4, '2024-08-10', '11:30:00', 'Completed',  'Dengue follow-up'),
(20, 13,'2024-08-17', '10:30:00', 'Completed',  'Crohns disease consult'),
(21, 14,'2024-08-24', '15:00:00', 'Completed',  'Urticaria'),
(22, 8, '2024-08-31', '09:30:00', 'Completed',  'Post-op physiotherapy'),
(23, 2, '2024-09-07', '10:00:00', 'Completed',  'Stress test result review'),
(24, 10,'2024-09-14', '09:00:00', 'Completed',  'Insulin resistance'),
(25, 6, '2024-09-21', '11:00:00', 'Completed',  'Chronic migraine'),
(26, 4, '2024-09-28', '10:30:00', 'Completed',  'Respiratory infection'),
(27, 12,'2024-10-05', '14:00:00', 'Completed',  'COPD exacerbation'),
(28, 8, '2024-10-12', '09:30:00', 'Completed',  'Bone density scan review'),
(29, 13,'2024-10-19', '11:30:00', 'Completed',  'Peptic ulcer follow-up'),
(30, 10,'2024-10-26', '10:00:00', 'Completed',  'Metformin adjustment'),
(31, 2, '2024-11-02', '09:00:00', 'Completed',  'Heart failure management'),
(32, 6, '2024-11-09', '10:30:00', 'Completed',  'Neuropathy pain'),
(33, 14,'2024-11-16', '15:00:00', 'Completed',  'Seborrheic dermatitis'),
(34, 4, '2024-11-23', '09:30:00', 'Completed',  'Jaundice'),
(35, 8, '2024-11-30', '11:00:00', 'Completed',  'Hip replacement review'),
(36, 12,'2024-12-07', '14:30:00', 'Completed',  'Pulmonary fibrosis checkup'),
(37, 10,'2024-12-14', '10:00:00', 'Completed',  'Hypoglycemia episode'),
(38, 2, '2024-12-21', '09:00:00', 'Completed',  'Annual heart review'),
(39, 13,'2025-01-04', '11:00:00', 'Completed',  'Acid reflux'),
(40, 6, '2025-01-11', '10:30:00', 'Completed',  'Alzheimer assessment'),
(41, 4, '2025-01-18', '09:30:00', 'Completed',  'Blood count checkup'),
(42, 8, '2025-01-25', '11:30:00', 'Completed',  'Post-surgery wound care'),
(43, 10,'2025-02-01', '10:00:00', 'Completed',  'Continuous glucose monitoring'),
(44, 2, '2025-02-08', '09:00:00', 'Completed',  'Rhythm disorder review'),
(45, 12,'2025-02-15', '14:00:00', 'Completed',  'Spirometry review'),
(46, 14,'2025-02-22', '15:30:00', 'Completed',  'Vitiligo treatment'),
(47, 6, '2025-03-01', '09:30:00', 'Completed',  'Dementia staging'),
(48, 4, '2025-03-08', '10:30:00', 'Completed',  'Hypertension'),
(49, 13,'2025-03-15', '11:00:00', 'Completed',  'Liver cirrhosis checkup'),
(50, 10,'2025-03-22', '10:00:00', 'Completed',  'Pre-diabetes management'),
(15, 1, '2025-03-25', '09:00:00', 'Scheduled',  'Cardiac review'),
(22, 7, '2025-03-26', '11:00:00', 'Scheduled',  'Ortho follow-up'),
(7,  3, '2025-03-27', '10:30:00', 'Cancelled',  'Patient requested cancel'),
(18, 9, '2025-03-28', '09:30:00', 'No-Show',    'Patient did not arrive'),
(30, 5, '2025-03-28', '14:00:00', 'Scheduled',  'Neuro consult'),
(44, 11,'2025-03-29', '10:00:00', 'Scheduled',  'Pulmonology follow-up'),
(2,  1, '2025-04-01', '09:00:00', 'Scheduled',  'Cardiology review'),
(10, 9, '2025-04-02', '11:00:00', 'Scheduled',  'Diabetes management'),
(33, 14,'2025-04-03', '15:00:00', 'Cancelled',  'Doctor unavailable'),
(48, 5, '2025-04-04', '09:30:00', 'No-Show',    'No confirmation received');


INSERT INTO diagnoses (appointment_id, icd_code, diagnosis_name, severity) VALUES
(1,  'I10',   'Essential Hypertension',                'Moderate'),
(2,  'R50.9', 'Fever of unknown origin',               'Mild'),
(3,  'M17.1', 'Primary osteoarthritis of knee',        'Moderate'),
(4,  'E11.9', 'Type 2 Diabetes Mellitus',              'Moderate'),
(5,  'G43.9', 'Migraine',                              'Mild'),
(6,  'J44.1', 'COPD exacerbation',                     'Severe'),
(7,  'I20.9', 'Unstable angina',                       'Severe'),
(8,  'Z00.0', 'General health examination',            'Mild'),
(9,  'K21.0', 'Gastroesophageal reflux with esophagitis', 'Mild'),
(10, 'E11.65','Type 2 Diabetes with hyperglycemia',    'Moderate'),
(11, 'L20.9', 'Atopic dermatitis',                     'Mild'),
(12, 'G43.1', 'Migraine with aura',                    'Moderate'),
(13, 'J11.1', 'Influenza with respiratory manifestations', 'Mild'),
(14, 'M54.5', 'Low back pain',                         'Moderate'),
(15, 'I10',   'Essential Hypertension',                'Severe'),
(16, 'E11.9', 'Type 2 Diabetes Mellitus',              'Moderate'),
(17, 'J45.50','Severe persistent asthma',              'Severe'),
(18, 'G54.4', 'Lumbosacral root disorders',            'Moderate'),
(19, 'A09',   'Infectious gastroenteritis',            'Mild'),
(20, 'K58.0', 'Irritable bowel syndrome with diarrhea','Moderate'),
(21, 'L30.9', 'Dermatitis, unspecified',               'Mild'),
(22, 'S83.9', 'Sports related ligament injury',        'Moderate'),
(23, 'I49.9', 'Cardiac arrhythmia',                    'Moderate'),
(24, 'E11.9', 'Type 2 Diabetes Mellitus',              'Moderate'),
(25, 'H81.1', 'Benign paroxysmal vertigo',             'Mild'),
(26, 'J00',   'Acute nasopharyngitis (Common Cold)',   'Mild'),
(27, 'J45.20','Mild intermittent asthma',              'Mild'),
(28, 'M84.3', 'Stress fracture',                       'Moderate'),
(29, 'K59.0', 'Constipation',                          'Mild'),
(30, 'E11.65','Type 2 Diabetes with hyperglycemia',    'Severe'),
(31, 'I25.1', 'Atherosclerotic heart disease',         'Severe'),
(32, 'G40.9', 'Epilepsy',                              'Moderate'),
(33, 'L40.0', 'Psoriasis vulgaris',                    'Moderate'),
(34, 'A01.0', 'Typhoid fever',                         'Moderate'),
(35, 'M16.1', 'Primary osteoarthritis of hip',         'Severe'),
(36, 'J44.1', 'COPD exacerbation',                     'Severe'),
(37, 'E11.9', 'Type 2 Diabetes Mellitus',              'Mild'),
(38, 'I50.9', 'Heart failure',                         'Severe'),
(39, 'K29.7', 'Gastritis',                             'Mild'),
(40, 'F06.7', 'Mild cognitive impairment',             'Moderate'),
(41, 'B54',   'Unspecified malaria',                   'Moderate'),
(42, 'M17.1', 'Primary osteoarthritis of knee',        'Severe'),
(43, 'E11.65','Type 2 Diabetes with hyperglycemia',    'Severe'),
(44, 'I10',   'Essential Hypertension',                'Moderate'),
(45, 'J84.9', 'Interstitial pulmonary disease',        'Severe'),
(46, 'B35.1', 'Tinea unguium (Nail fungal infection)', 'Mild'),
(47, 'G20',   'Parkinson disease',                     'Severe'),
(48, 'N39.0', 'Urinary tract infection',               'Mild'),
(49, 'K27.9', 'Peptic ulcer',                          'Moderate'),
(50, 'E11.9', 'Type 2 Diabetes Mellitus',              'Moderate'),
(51, 'I25.1', 'Atherosclerotic heart disease',         'Severe'),
(52, 'D64.9', 'Anaemia',                               'Moderate'),
(53, 'M47.8', 'Spondylosis',                           'Moderate'),
(54, 'E04.1', 'Thyroid nodule',                        'Mild'),
(55, 'G40.9', 'Epilepsy',                              'Moderate'),
(56, 'G47.33','Obstructive sleep apnea',               'Moderate'),
(57, 'I20.0', 'Unstable angina',                       'Severe'),
(58, 'E55.9', 'Vitamin D deficiency',                  'Mild'),
(59, 'K73.9', 'Chronic hepatitis',                     'Moderate'),
(60, 'E07.9', 'Thyroid disorder',                      'Mild'),
(61, 'L20.9', 'Atopic dermatitis',                     'Mild'),
(62, 'G40.9', 'Epilepsy',                              'Severe'),
(63, 'U09.9', 'Post-COVID condition',                  'Moderate'),
(64, 'M51.1', 'Lumbar disc degeneration',              'Moderate'),
(65, 'E78.5', 'Hyperlipidaemia',                       'Moderate'),
(66, 'E11.9', 'Type 2 Diabetes Mellitus',              'Mild'),
(67, 'J44.1', 'COPD exacerbation',                     'Severe'),
(68, 'G63',   'Peripheral neuropathy',                 'Moderate'),
(69, 'A97.9', 'Dengue fever',                          'Moderate'),
(70, 'K50.9', 'Crohn disease',                         'Severe'),
(71, 'L50.9', 'Urticaria',                             'Mild'),
(72, 'M96.1', 'Post-surgical musculoskeletal pain',    'Mild'),
(73, 'I47.2', 'Ventricular tachycardia',               'Severe'),
(74, 'E11.65','Type 2 Diabetes with hyperglycemia',    'Severe'),
(75, 'G43.3', 'Complicated migraine',                  'Moderate'),
(76, 'J06.9', 'Acute upper respiratory infection',     'Mild'),
(77, 'J44.1', 'COPD exacerbation',                     'Severe'),
(78, 'M85.0', 'Osteoporosis',                          'Moderate'),
(79, 'K27.9', 'Peptic ulcer',                          'Moderate'),
(80, 'E11.9', 'Type 2 Diabetes Mellitus',              'Mild'),
(81, 'I50.9', 'Heart failure',                         'Severe'),
(82, 'G54.4', 'Neuropathy pain',                       'Moderate'),
(83, 'L21.0', 'Seborrheic dermatitis',                 'Mild'),
(84, 'K72.9', 'Hepatic failure',                       'Severe'),
(85, 'M16.1', 'Primary osteoarthritis of hip',         'Severe'),
(86, 'J84.9', 'Pulmonary fibrosis',                    'Severe'),
(87, 'E16.0', 'Hypoglycemia',                          'Moderate'),
(88, 'I25.1', 'Atherosclerotic heart disease',         'Severe'),
(89, 'K21.0', 'Gastroesophageal reflux',               'Mild'),
(90, 'F00.1', 'Alzheimer dementia (moderate stage)',   'Severe'),
(91, 'D64.9', 'Anaemia',                               'Mild'),
(92, 'T14.9', 'Post-surgical wound infection',         'Moderate'),
(93, 'E11.65','Type 2 Diabetes with hyperglycemia',    'Severe'),
(94, 'I49.9', 'Cardiac arrhythmia',                    'Moderate'),
(95, 'J45.50','Severe persistent asthma',              'Severe'),
(96, 'L80',   'Vitiligo',                              'Mild'),
(97, 'G30.9', 'Alzheimer disease',                     'Severe'),
(98, 'I10',   'Essential Hypertension',                'Moderate'),
(99, 'K74.6', 'Liver cirrhosis',                       'Severe'),
(100,'E11.9', 'Type 2 Diabetes Mellitus',              'Mild'),
(101,'I10',   'Essential Hypertension',                'Mild'),
(102,'M17.1', 'Primary osteoarthritis of knee',        'Mild'),
(103,'I20.9', 'Unstable angina',                       'Severe'),
(104,'E11.9', 'Type 2 Diabetes Mellitus',              'Moderate'),
(105,'G43.9', 'Migraine',                              'Mild'),
(106,'J44.1', 'COPD exacerbation',                     'Severe'),
(107,'I10',   'Essential Hypertension',                'Moderate'),
(108,'E11.9', 'Type 2 Diabetes Mellitus',              'Moderate'),
(109,'L40.0', 'Psoriasis vulgaris',                    'Mild'),
(110,'I49.9', 'Cardiac arrhythmia',                    'Moderate');

INSERT INTO prescriptions (appointment_id, medicine_name, dosage, duration_days) VALUES
(1,  'Amlodipine',       '5mg once daily',          30),
(1,  'Atenolol',         '50mg once daily',          30),
(2,  'Paracetamol',      '500mg thrice daily',        5),
(2,  'ORS',              '1 sachet after each loose stool', 5),
(3,  'Diclofenac',       '75mg twice daily',         10),
(3,  'Pantoprazole',     '40mg once daily',          10),
(4,  'Metformin',        '500mg twice daily',        90),
(4,  'Glimepiride',      '1mg before breakfast',     90),
(5,  'Sumatriptan',      '50mg at onset',             5),
(5,  'Domperidone',      '10mg thrice daily',         5),
(6,  'Salbutamol inhaler','2 puffs SOS',             30),
(6,  'Budesonide inhaler','200mcg twice daily',      30),
(7,  'Nitroglycerin',    '0.5mg sublingual SOS',     30),
(7,  'Aspirin',          '75mg once daily',          30),
(8,  'Vitamin D3',       '1000 IU once daily',       30),
(9,  'Pantoprazole',     '40mg twice daily',         14),
(9,  'Domperidone',      '10mg before meals',        14),
(10, 'Metformin',        '1000mg twice daily',       90),
(10, 'Insulin Glargine', '10 units at bedtime',      90),
(11, 'Clobetasol cream', 'Apply twice daily',        14),
(11, 'Cetirizine',       '10mg at night',            14),
(12, 'Topiramate',       '25mg twice daily',         60),
(12, 'Propranolol',      '40mg twice daily',         60),
(13, 'Amoxicillin',      '500mg thrice daily',        7),
(13, 'Cetirizine',       '10mg once daily',           5),
(14, 'Ibuprofen',        '400mg thrice daily',        7),
(14, 'Methocarbamol',    '500mg thrice daily',        7),
(15, 'Amlodipine',       '10mg once daily',          30),
(15, 'Losartan',         '50mg once daily',          30),
(16, 'Metformin',        '500mg twice daily',        90),
(17, 'Formoterol inhaler','12mcg twice daily',       30),
(17, 'Prednisolone',     '30mg once daily',           7),
(18, 'Gabapentin',       '300mg thrice daily',       30),
(18, 'Methylcobalamin',  '500mcg once daily',        30),
(19, 'ORS',              '1 sachet 4 hourly',         3),
(19, 'Metronidazole',    '400mg thrice daily',        5),
(20, 'Mebeverine',       '135mg thrice daily',       21),
(20, 'Ispaghula husk',   '1 sachet twice daily',     21),
(21, 'Hydrocortisone cream','Apply twice daily',     14),
(22, 'Naproxen',         '500mg twice daily',        10),
(22, 'Tramadol',         '50mg SOS',                 10),
(23, 'Metoprolol',       '25mg twice daily',         30),
(23, 'Verapamil',        '80mg thrice daily',        30),
(24, 'Metformin',        '1000mg twice daily',       90),
(25, 'Betahistine',      '16mg thrice daily',        14),
(26, 'Paracetamol',      '500mg thrice daily',        5),
(27, 'Salbutamol inhaler','2 puffs every 4 hours',   14),
(28, 'Calcium carbonate','500mg twice daily',        30),
(28, 'Vitamin D3',       '2000 IU daily',            30),
(29, 'Lactulose',        '15ml twice daily',         14),
(30, 'Insulin Glargine', '20 units at bedtime',      90),
(30, 'Metformin',        '1000mg twice daily',       90),
(31, 'Clopidogrel',      '75mg once daily',          30),
(31, 'Ramipril',         '5mg once daily',           30),
(32, 'Levetiracetam',    '500mg twice daily',        90),
(33, 'Methotrexate',     '15mg once weekly',         84),
(33, 'Folic acid',       '5mg once weekly',          84),
(34, 'Ciprofloxacin',    '500mg twice daily',         7),
(34, 'ORS',              '1 sachet 4 hourly',         5),
(35, 'Etoricoxib',       '60mg once daily',          14),
(36, 'Tiotropium inhaler','18mcg once daily',        30),
(36, 'Prednisolone',     '40mg once daily tapering',  7),
(37, 'Metformin',        '500mg twice daily',        90),
(38, 'Furosemide',       '40mg once daily',          30),
(38, 'Spironolactone',   '25mg once daily',          30),
(39, 'Omeprazole',       '20mg twice daily',         14),
(40, 'Donepezil',        '5mg at bedtime',           90),
(40, 'Memantine',        '10mg once daily',          90),
(41, 'Chloroquine',      '250mg twice daily',         3),
(42, 'Etoricoxib',       '90mg once daily',          14),
(42, 'Pantoprazole',     '40mg once daily',          14),
(43, 'Insulin Aspart',   '8 units before meals',     90),
(43, 'Insulin Glargine', '24 units at bedtime',      90),
(44, 'Telmisartan',      '40mg once daily',          30),
(45, 'N-Acetylcysteine', '600mg twice daily',        30),
(46, 'Fluconazole',      '150mg once weekly',        28),
(47, 'Levodopa',         '100mg thrice daily',       90),
(47, 'Carbidopa',        '25mg thrice daily',        90),
(48, 'Nitrofurantoin',   '100mg twice daily',         7),
(48, 'Cranberry extract','500mg twice daily',         7),
(49, 'Omeprazole',       '40mg twice daily',         28),
(49, 'Sucralfate',       '1g four times daily',      28),
(50, 'Metformin',        '1000mg twice daily',       90),
(51, 'Atorvastatin',     '40mg once daily',          30),
(51, 'Aspirin',          '75mg once daily',          30),
(52, 'Ferrous sulphate', '200mg twice daily',        30),
(52, 'Folic acid',       '5mg once daily',           30),
(53, 'Pregabalin',       '75mg twice daily',         30),
(54, 'Levothyroxine',    '50mcg once daily',         90),
(55, 'Sodium valproate', '500mg twice daily',        90),
(56, 'CPAP therapy',     'Nightly use — pressure 8cmH2O', 30),
(57, 'Nitroglycerin',    '0.5mg sublingual SOS',     30),
(57, 'Aspirin',          '75mg once daily',          30),
(58, 'Vitamin D3',       '60000 IU weekly',          12),
(58, 'Calcium carbonate','500mg twice daily',        84),
(59, 'Tenofovir',        '300mg once daily',         90),
(60, 'Levothyroxine',    '75mcg once daily',         90),
(61, 'Tacrolimus ointment','Apply twice daily',      28),
(62, 'Phenytoin',        '100mg thrice daily',       90),
(63, 'Vitamin C',        '500mg once daily',         30),
(63, 'B-Complex',        '1 tablet once daily',      30),
(64, 'Pregabalin',       '150mg twice daily',        30),
(65, 'Rosuvastatin',     '10mg once daily',          30),
(66, 'Metformin',        '500mg twice daily',        90),
(67, 'Salbutamol inhaler','2 puffs every 4 hours',   14),
(67, 'Prednisolone',     '30mg tapering dose',        7),
(68, 'Alpha-lipoic acid','600mg once daily',         30),
(68, 'Gabapentin',       '300mg at night',           30),
(69, 'Paracetamol',      '1g thrice daily',           7),
(70, 'Mesalazine',       '400mg thrice daily',       90),
(70, 'Prednisolone',     '30mg once daily',          14),
(71, 'Fexofenadine',     '180mg once daily',         14),
(72, 'Diclofenac',       '75mg twice daily',          7),
(73, 'Amiodarone',       '200mg thrice daily',       30),
(74, 'Insulin Aspart',   '10 units before meals',    90),
(75, 'Topiramate',       '50mg twice daily',         60),
(76, 'Amoxicillin',      '500mg thrice daily',        5),
(77, 'Tiotropium inhaler','18mcg once daily',        30),
(78, 'Alendronate',      '70mg once weekly',         90),
(78, 'Calcium carbonate','500mg twice daily',        90),
(79, 'Pantoprazole',     '40mg twice daily',         28),
(80, 'Metformin',        '500mg twice daily',        90),
(81, 'Digoxin',          '0.25mg once daily',        30),
(81, 'Furosemide',       '80mg once daily',          30),
(82, 'Pregabalin',       '75mg twice daily',         30),
(83, 'Ketoconazole shampoo','Use twice weekly',      28),
(84, 'Lactulose',        '30ml thrice daily',        30),
(84, 'Rifaximin',        '400mg thrice daily',        7),
(85, 'Tramadol',         '100mg twice daily',        14),
(86, 'Pirfenidone',      '801mg thrice daily',       90),
(87, 'Dextrose 50%',     'IV bolus once',             1),
(87, 'Glucagon kit',     '1mg IM SOS',               30),
(88, 'Atorvastatin',     '80mg once daily',          30),
(88, 'Clopidogrel',      '75mg once daily',          30),
(89, 'Rabeprazole',      '20mg twice daily',         14),
(90, 'Rivastigmine',     '1.5mg twice daily',        90),
(91, 'Iron sucrose',     'IV infusion weekly',        4),
(92, 'Amoxicillin-Clavulanate','625mg twice daily', 10),
(93, 'Insulin Glargine', '30 units at bedtime',      90),
(94, 'Bisoprolol',       '2.5mg once daily',         30),
(95, 'Prednisolone',     '40mg once daily',           7),
(95, 'Montelukast',      '10mg at night',            30),
(96, 'Tacrolimus ointment','Apply twice daily',      60),
(97, 'Memantine',        '20mg once daily',          90),
(98, 'Amlodipine',       '5mg once daily',           30),
(99, 'Rifaximin',        '400mg thrice daily',        7),
(99, 'Propranolol',      '40mg twice daily',         30),
(100,'Metformin',        '1000mg twice daily',       90);


INSERT INTO billing (appointment_id, consultation_fee, medicine_cost, lab_charges, total_amount, payment_status, payment_date) VALUES
(1,   800,  450,  1200, 2450, 'Paid',      '2023-02-10'),
(2,   500,  200,   300, 1000, 'Paid',      '2023-02-14'),
(3,   700,  350,   800, 1850, 'Paid',      '2023-03-05'),
(4,   600,  900,  1500, 3000, 'Insurance', '2023-03-12'),
(5,   600,  300,   500, 1400, 'Paid',      '2023-03-22'),
(6,   900,  800,  2000, 3700, 'Insurance', '2023-04-01'),
(7,   900,  600,  2500, 4000, 'Paid',      '2023-04-08'),
(8,   400,  150,     0,  550, 'Paid',      '2023-04-15'),
(9,   600,  350,   600, 1550, 'Paid',      '2023-04-22'),
(10,  600,  950,  1800, 3350, 'Insurance', '2023-05-02'),
(11,  500,  250,   400, 1150, 'Paid',      '2023-05-10'),
(12,  600,  400,   700, 1700, 'Paid',      '2023-05-18'),
(13,  400,  200,   200,  800, 'Paid',      '2023-06-01'),
(14,  700,  300,   500, 1500, 'Paid',      '2023-06-12'),
(15,  800,  500,  1200, 2500, 'Insurance', '2023-06-20'),
(16,  600,  900,  1600, 3100, 'Insurance', '2023-07-05'),
(17,  900,  700,  1500, 3100, 'Paid',      '2023-07-14'),
(18,  600,  350,   600, 1550, 'Paid',      '2023-07-22'),
(19,  400,  150,   300,  850, 'Paid',      '2023-08-02'),
(20,  600,  400,   800, 1800, 'Paid',      '2023-08-10'),
(21,  500,  200,   300, 1000, 'Paid',      '2023-08-18'),
(22,  700,  300,   600, 1600, 'Paid',      '2023-08-28'),
(23,  800,  450,  1800, 3050, 'Insurance', '2023-09-04'),
(24,  600,  900,  1500, 3000, 'Insurance', '2023-09-12'),
(25,  600,  300,   400, 1300, 'Paid',      '2023-09-20'),
(26,  400,  150,     0,  550, 'Paid',      '2023-09-28'),
(27,  900,  650,  1200, 2750, 'Paid',      '2023-10-06'),
(28,  700,  400,  1100, 2200, 'Insurance', '2023-10-14'),
(29,  600,  200,   400, 1200, 'Paid',      '2023-10-22'),
(30,  600, 1000,  2200, 3800, 'Insurance', '2023-10-30'),
(31,  900,  700,  3000, 4600, 'Insurance', '2023-11-07'),
(32,  600,  500,  1000, 2100, 'Paid',      '2023-11-15'),
(33,  500,  600,   800, 1900, 'Paid',      '2023-11-22'),
(34,  500,  300,   700, 1500, 'Paid',      '2023-11-30'),
(35,  900,  500,  2500, 3900, 'Insurance', '2023-12-08'),
(36,  900,  800,  1800, 3500, 'Insurance', '2023-12-16'),
(37,  600,  850,  1200, 2650, 'Paid',      '2023-12-22'),
(38,  800,  600,  3500, 4900, 'Insurance', '2024-01-05'),
(39,  600,  300,   500, 1400, 'Paid',      '2024-01-12'),
(40,  600,  500,  2000, 3100, 'Insurance', '2024-01-19'),
(41,  400,  250,   600, 1250, 'Paid',      '2024-01-26'),
(42,  900,  600,  3000, 4500, 'Insurance', '2024-02-02'),
(43,  600, 1100,  2000, 3700, 'Insurance', '2024-02-09'),
(44,  800,  500,  1000, 2300, 'Paid',      '2024-02-16'),
(45,  900,  700,  2500, 4100, 'Insurance', '2024-02-23'),
(46,  500,  300,   200, 1000, 'Paid',      '2024-03-02'),
(47,  600,  800,  1500, 2900, 'Insurance', '2024-03-09'),
(48,  400,  200,   300,  900, 'Paid',      '2024-03-16'),
(49,  600,  400,   800, 1800, 'Paid',      '2024-03-23'),
(50,  600,  900,  1600, 3100, 'Paid',      '2024-03-30'),
(51,  800,  550,  2800, 4150, 'Insurance', '2024-04-06'),
(52,  500,  300,   600, 1400, 'Paid',      '2024-04-13'),
(53,  700,  400,   800, 1900, 'Paid',      '2024-04-20'),
(54,  600,  350,  1200, 2150, 'Paid',      '2024-04-27'),
(55,  600,  500,  1000, 2100, 'Paid',      '2024-05-04'),
(56,  900,  600,  1800, 3300, 'Insurance', '2024-05-11'),
(57,  900,  600,  2500, 4000, 'Insurance', '2024-05-18'),
(58,  400,  200,   400, 1000, 'Paid',      '2024-05-25'),
(59,  800,  600,  2200, 3600, 'Insurance', '2024-06-01'),
(60,  600,  350,  1000, 1950, 'Paid',      '2024-06-08'),
(61,  500,  250,   350, 1100, 'Paid',      '2024-06-15'),
(62,  600,  500,  1200, 2300, 'Insurance', '2024-06-22'),
(63,  400,  200,   500, 1100, 'Paid',      '2024-06-29'),
(64,  700,  400,  1500, 2600, 'Insurance', '2024-07-06'),
(65,  800,  450,  1200, 2450, 'Paid',      '2024-07-13'),
(66,  600,  850,  1500, 2950, 'Insurance', '2024-07-20'),
(67,  900,  750,  1500, 3150, 'Insurance', '2024-07-27'),
(68,  600,  350,   800, 1750, 'Paid',      '2024-08-03'),
(69,  400,  200,   700, 1300, 'Paid',      '2024-08-10'),
(70,  800,  700,  2500, 4000, 'Insurance', '2024-08-17'),
(71,  500,  200,   200,  900, 'Paid',      '2024-08-24'),
(72,  700,  300,   400, 1400, 'Paid',      '2024-08-31'),
(73,  900,  600,  3500, 5000, 'Insurance', '2024-09-07'),
(74,  600, 1100,  2000, 3700, 'Insurance', '2024-09-14'),
(75,  600,  400,   700, 1700, 'Paid',      '2024-09-21'),
(76,  400,  150,   100,  650, 'Paid',      '2024-09-28'),
(77,  900,  750,  1800, 3450, 'Insurance', '2024-10-05'),
(78,  700,  500,  1500, 2700, 'Insurance', '2024-10-12'),
(79,  600,  400,   700, 1700, 'Paid',      '2024-10-19'),
(80,  600,  850,  1500, 2950, 'Paid',      '2024-10-26'),
(81,  900,  700,  3500, 5100, 'Insurance', '2024-11-02'),
(82,  600,  350,   600, 1550, 'Paid',      '2024-11-09'),
(83,  500,  200,   200,  900, 'Paid',      '2024-11-16'),
(84,  800,  600,  4000, 5400, 'Insurance', '2024-11-23'),
(85,  900,  500,  3000, 4400, 'Insurance', '2024-11-30'),
(86,  900,  900,  2500, 4300, 'Insurance', '2024-12-07'),
(87,  600,  300,  1500, 2400, 'Paid',      '2024-12-14'),
(88,  900,  650,  3000, 4550, 'Insurance', '2024-12-21'),
(89,  600,  300,   400, 1300, 'Paid',      '2025-01-04'),
(90,  600,  800,  2500, 3900, 'Insurance', '2025-01-11'),
(91,  500,  300,   800, 1600, 'Paid',      '2025-01-18'),
(92,  700,  400,   600, 1700, 'Paid',      '2025-01-25'),
(93,  600, 1100,  2200, 3900, 'Insurance', '2025-02-01'),
(94,  800,  500,  1800, 3100, 'Insurance', '2025-02-08'),
(95,  900,  700,  1500, 3100, 'Insurance', '2025-02-15'),
(96,  500,  300,   200, 1000, 'Paid',      '2025-02-22'),
(97,  600,  800,  2000, 3400, 'Insurance', '2025-03-01'),
(98,  800,  500,  1000, 2300, 'Paid',      '2025-03-08'),
(99,  800,  600,  4500, 5900, 'Insurance', '2025-03-15'),
(100, 600,  900,  1600, 3100, 'Paid',      '2025-03-22'),
(101, 800,    0,     0,  800, 'Pending',   NULL),
(102, 700,    0,     0,  700, 'Pending',   NULL),
(103, 900,    0,     0,  900, 'Pending',   NULL),
(104, 600,    0,     0,  600, 'Pending',   NULL),
(105, 600,    0,     0,  600, 'Pending',   NULL),
(106, 900,    0,     0,  900, 'Pending',   NULL),
(107, 800,    0,     0,  800, 'Pending',   NULL),
(108, 600,    0,     0,  600, 'Pending',   NULL),
(109, 500,    0,     0,  500, 'Pending',   NULL),
(110, 800,    0,     0,  800, 'Pending',   NULL);


-- SELECT 'patients'     AS tbl, COUNT(*) AS rows FROM patients
-- UNION ALL
-- SELECT 'doctors',     COUNT(*) FROM doctors
-- UNION ALL
-- SELECT 'appointments',COUNT(*) FROM appointments
-- -- UNION ALL
--  SELECT 'diagnoses',   COUNT(*) FROM diagnoses
-- -- UNION ALL
--  SELECT 'prescriptions',COUNT(*) FROM prescriptions
-- -- UNION ALL
 -- SELECT 'billing',     COUNT(*) FROM billing;
 
-- Phase1_beginner_queries.sql
-- Q1. List all patients registered in 2024
select full_name , dob , city from patients 
where registered_on between '2024-01-01' AND '2024-12-31'
order by registered_on DESC;

-- -- Q2. Count patients by gender
select gender , count(*) as total_patients from patients 
group by gender;

-- Q3. Find all completed appointments
select a.appointment_id, p.full_name as patient, d.full_name as doctor, a.appointment_date
from appointments a 
join patients p on a.patient_id = p.patient_id 
join doctors d on a.doctor_id = d.doctor_id where a.status = "Completed"
order by a.appointment_date DESC;

-- Q4. Total revenue collected (only paid bills)
select medicine_name, count(*) as prescription_count from prescriptions
group by medicine_name
order by prescription_count desc
limit 5;

-- Q5. Top 5 most prescribed medicines
select medicine_name, count(*) as prescription_count from prescriptions 
group by medicine_name
order by prescription_count desc
limit 5;

-- Q6. Average consultation fee by doctor specialization
select d.specialization, Round(avg(b.consultation_fee),2) as avg_fee from billing b
join appointments a on b.appointment_id = a.appointment_id
join doctors d on a.doctor_id = d.doctor_id 
group by d.specialization 
order by avg_fee desc;

-- Q7. Patients from a specific city (search filter)
select full_name , phone, blood_group from patients
where city like 'Chennai';

-- Phase2_intermediate_queries.sql
-- Q8. Doctor performance: total appointments + completion rate
select d.full_name, d.specialization, count(a.appointment_id) as total_appointments, sum(case when a.status = 'ompleted' Then 1 else 0 end) as completed,
round(sum(case when a.status = 'Completed' Then 1 else 0 end) * 100.0
/ count(a.appointment_id), 1) as completion_rate_pct
from doctors d 
left join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.full_name, d.specialization
order by completion_rate_pct desc;

-- Q9. Monthly appointment trend
select date_format(appointment_date, '%Y-%m') as month, 
count(*) as total_appointments,
sum(case when status = 'Completed' Then 1 else 0 end) as Completed,
sum(case when status = 'Cancelled' Then 1 else 0 end) as cancelled
from appointments
group by month
order by month;

-- Q10. Patients with multiple severe diagnoses
select p.full_name,p.city, count(dg.diagnosis_id) as severe_diagnoses
from patients p 
join appointments a on p.patient_id = a.patient_id
join diagnoses dg on a.appointment_id = dg.diagnosis_id
where dg.severity= 'Severe'
group by p.patient_id, p.full_name, p.city
having count(dg.diagnosis_id) >= 2
order by severe_diagnoses desc;

-- Q11. Bill summary per patient with all diagnoses listed
select p.full_name, sum(b.total_amount) as lifetime_billing,
group_concat(distinct dg.diagnosis_name order by dg.diagnosis_name separator ' | ')
as all_diagnoses from patients p
join appointments a on p.patient_id = a.patient_id
join billing b on a.appointment_id = b.appointment_id
left join diagnoses dg on a.appointment_id = dg.appointment_id
group by p.patient_id, p.full_name
order by lifetime_billing desc;

-- Q12. Patients who never had a follow-up after a severe diagnosis
SELECT DISTINCT p.patient_id, p.full_name, p.phone
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN diagnoses dg ON a.appointment_id = dg.appointment_id
WHERE dg.severity = 'Severe'
AND p.patient_id NOT IN (
    SELECT DISTINCT a2.patient_id
    FROM appointments a2
    WHERE a2.appointment_date > (
        SELECT MIN(a3.appointment_date)
        FROM appointments a3
        JOIN diagnoses dg3 ON a3.appointment_id = dg3.appointment_id
        WHERE a3.patient_id = p.patient_id AND dg3.severity = 'Severe'
    )
);

-- Q13. Add useful indexes for performance
create index idx_appt_date on appointments(appointment_date);
create index idx_appt_status on appointments(status);
create index idx_billing_status on billing(payment_status);
create index idx_diag_severity on diagnoses(severity);

-- Phase3_advanced_queries.sql
-- Q14. Rank doctors by revenue generated (window function)
SELECT d.full_name, d.specialization,
       SUM(b.total_amount) AS total_revenue,
       RANK() OVER (PARTITION BY d.specialization
                    ORDER BY SUM(b.total_amount) DESC) AS rank_in_dept,
       DENSE_RANK() OVER (ORDER BY SUM(b.total_amount) DESC) AS overall_rank
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY d.doctor_id, d.full_name, d.specialization;

-- Q15. Running total of monthly revenue (window function)
WITH monthly_revenue AS (
    SELECT DATE_FORMAT(b.payment_date, '%Y-%m') AS month,
           SUM(b.total_amount) AS revenue
    FROM billing
    WHERE payment_status = 'Paid'
    GROUP BY month
)
SELECT month, revenue,
       SUM(revenue) OVER (ORDER BY month) AS running_total,
       ROUND(revenue - LAG(revenue) OVER (ORDER BY month), 2) AS mom_change
FROM monthly_revenue;

-- Q16. Patient risk classification using CTE + CASE
WITH patient_stats AS (
    SELECT p.patient_id, p.full_name,
           COUNT(DISTINCT a.appointment_id) AS total_visits,
           SUM(CASE WHEN dg.severity = 'Severe' THEN 1 ELSE 0 END) AS severe_count,
           SUM(b.total_amount) AS total_billed
    FROM patients p
    LEFT JOIN appointments a ON p.patient_id = a.patient_id
    LEFT JOIN diagnoses dg ON a.appointment_id = dg.appointment_id
    LEFT JOIN billing b ON a.appointment_id = b.appointment_id
    GROUP BY p.patient_id, p.full_name
)
SELECT full_name, total_visits, severe_count, total_billed,
       CASE
           WHEN severe_count >= 3 THEN 'High Risk'
           WHEN severe_count BETWEEN 1 AND 2 THEN 'Moderate Risk'
           ELSE 'Low Risk'
       END AS risk_category
FROM patient_stats
ORDER BY severe_count DESC;

-- Q17. Stored procedure: get doctor summary report
DELIMITER //
CREATE PROCEDURE GetDoctorReport(IN dept_name VARCHAR(60))
BEGIN
    SELECT d.full_name, d.specialization,
           COUNT(a.appointment_id) AS appointments,
           ROUND(AVG(b.total_amount), 2) AS avg_bill,
           SUM(b.total_amount) AS total_revenue
    FROM doctors d
    LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
    LEFT JOIN billing b ON a.appointment_id = b.appointment_id
    WHERE d.department = dept_name
    GROUP BY d.doctor_id
    ORDER BY total_revenue DESC;
END //
DELIMITER ;

-- Usage: CALL GetDoctorReport('Cardiology');

-- Q5. View: active patient dashboard
CREATE VIEW vw_active_patients AS
SELECT p.patient_id, p.full_name, p.blood_group,
       MAX(a.appointment_date) AS last_visit,
       COUNT(a.appointment_id) AS total_appointments,
       SUM(b.total_amount) AS lifetime_spend
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN billing b ON a.appointment_id = b.appointment_id
WHERE a.status = 'Completed'
GROUP BY p.patient_id, p.full_name, p.blood_group;

-- Q6. Trigger: auto-set total amount on billing insert
DELIMITER //
CREATE TRIGGER trg_billing_total
BEFORE INSERT ON billing
FOR EACH ROW
BEGIN
    SET NEW.total_amount = COALESCE(NEW.consultation_fee, 0)
                         + COALESCE(NEW.medicine_cost, 0)
                         + COALESCE(NEW.lab_charges, 0);
END //
DELIMITER ;

-- Q18. Scheduled event: flag overdue pending bills daily
CREATE EVENT evt_flag_overdue_bills
ON SCHEDULE EVERY 1 DAY
DO
  UPDATE billing
  SET payment_status = 'Pending'
  WHERE payment_status = 'Pending'
  AND payment_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);