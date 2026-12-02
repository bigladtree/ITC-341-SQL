-- Create all tables
CREATE TABLE employees (
    empId       NUMBER(6) PRIMARY KEY,
    firstName   VARCHAR2(40) NOT NULL,
    lastName    VARCHAR2(40) NOT NULL,
    occupation  VARCHAR2(40) NOT NULL
);

CREATE TABLE doctors (
    docId       NUMBER(6) PRIMARY KEY,
    firstName   VARCHAR2(40) NOT NULL,
    lastName    VARCHAR2(40) NOT NULL,
    patients    VARCHAR2(100),
    ssn         VARCHAR2(11) UNIQUE
);

CREATE TABLE patients (
    patientId   NUMBER(8) PRIMARY KEY,
    firstName   VARCHAR2(40) NOT NULL,
    lastName    VARCHAR2(40) NOT NULL,
    disease     VARCHAR2(120),
    ssn         VARCHAR2(11) UNIQUE,
    phoneNum    VARCHAR2(20) UNIQUE,
    roomNum     VARCHAR2(10),
    treatment   VARCHAR2(200),
    daysIn      NUMBER(4),
    docId       NUMBER(6),
    careEmpId   NUMBER(6),

    CONSTRAINT fk_patient_doctor
        FOREIGN KEY (docId) REFERENCES doctors (docId),

    CONSTRAINT fk_patient_employee
        FOREIGN KEY (careEmpId) REFERENCES employees (empId)
);

CREATE TABLE rooms (
    patientId      NUMBER(8) PRIMARY KEY,
    roomNum        VARCHAR2(10) NOT NULL UNIQUE,
    roomType       VARCHAR2(30) NOT NULL,
    tendingEmpId   NUMBER(6),

    CONSTRAINT fk_room_patient
        FOREIGN KEY (patientId) REFERENCES patients (patientId),

    CONSTRAINT fk_room_employee
        FOREIGN KEY (tendingEmpId) REFERENCES employees (empId)
);

CREATE TABLE billing (
    patId       NUMBER(8) PRIMARY KEY,
    amount      NUMBER(10,2) NOT NULL,
    treatment   VARCHAR2(200),

    CONSTRAINT fk_billing_patient
        FOREIGN KEY (patId) REFERENCES patients (patientId),

    CONSTRAINT ck_billing_amount
        CHECK (amount >= 0)
);


-- Insert sample data
INSERT INTO employees (empId, firstName, lastName, occupation)
VALUES (101, 'Ava', 'Patel', 'Nurse');

INSERT INTO employees (empId, firstName, lastName, occupation)
VALUES (102, 'Noah', 'Brooks', 'Phlebotomist');

INSERT INTO employees (empId, firstName, lastName, occupation)
VALUES (103, 'Chris', 'Smith', 'Intern');

INSERT INTO employees (empId, firstName, lastName, occupation)
VALUES (104, 'Matthew', 'Marshall', 'Scrub Tech');

INSERT INTO employees (empId, firstName, lastName, occupation)
VALUES (105, 'Lisa', 'Walters', 'Resident');



INSERT INTO doctors (docId, firstName, lastName, patients, ssn)
VALUES (201, 'Leah', 'Morgan', NULL, '201-22-3301');

INSERT INTO doctors (docId, firstName, lastName, patients, ssn)
VALUES (202, 'Rachel', 'Bailey', NULL, '202-22-4718');

INSERT INTO doctors (docId, firstName, lastName, patients, ssn)
VALUES (203, 'Lucia', 'Caminos', NULL, '203-51-1801');

INSERT INTO doctors (docId, firstName, lastName, patients, ssn)
VALUES (204, 'Robert', 'Parks', NULL, '204-90-0924');

INSERT INTO doctors (docId, firstName, lastName, patients, ssn)
VALUES (205, 'Jason', 'Duval', NULL, '205-41-4810');


-- roomNum is NULL for now because the Rooms table refers to Patients
INSERT INTO patients
    (patientId, firstName, lastName, disease, ssn, phoneNum,
     roomNum, treatment, daysIn, docId, careEmpId)
VALUES
    (1001, 'Olivia', 'Diaz', 'Hypertension', '222-33-4401',
     '212-555-1001', NULL, 'Medication and blood pressure monitoring',
     4, 201, 101);

INSERT INTO patients
    (patientId, firstName, lastName, disease, ssn, phoneNum,
     roomNum, treatment, daysIn, docId, careEmpId)
VALUES
    (1002, 'Liam', 'Turner', 'Fracture', '222-33-4402',
     '212-555-1002', NULL, 'Cast application and X-ray',
     6, 202, 102);

INSERT INTO patients
    (patientId, firstName, lastName, disease, ssn, phoneNum,
     roomNum, treatment, daysIn, docId, careEmpId)
VALUES
    (1003, 'Emma', 'Wilson', 'Pneumonia', '222-33-4403',
     '212-555-1003', NULL, 'Antibiotics and oxygen therapy',
     5, 203, 103);

INSERT INTO patients
    (patientId, firstName, lastName, disease, ssn, phoneNum,
     roomNum, treatment, daysIn, docId, careEmpId)
VALUES
    (1004, 'Mason', 'Brooks', 'Appendicitis', '222-33-4404',
     '212-555-1004', NULL, 'Appendectomy and post-operative care',
     3, 204, 104);

INSERT INTO patients
    (patientId, firstName, lastName, disease, ssn, phoneNum,
     roomNum, treatment, daysIn, docId, careEmpId)
VALUES
    (1005, 'Sophia', 'Bennett', 'Migraine', '222-33-4405',
     '212-555-1005', NULL, 'Pain management and observation',
     2, 205, 105);



INSERT INTO rooms (patientId, roomNum, roomType, tendingEmpId)
VALUES (1001, '101', 'Patient Room', 101);

INSERT INTO rooms (patientId, roomNum, roomType, tendingEmpId)
VALUES (1002, '102', 'Patient Room', 102);

INSERT INTO rooms (patientId, roomNum, roomType, tendingEmpId)
VALUES (1003, 'ICU-1', 'ICU', 103);

INSERT INTO rooms (patientId, roomNum, roomType, tendingEmpId)
VALUES (1004, 'OR-1', 'Operating Theater', 104);

INSERT INTO rooms (patientId, roomNum, roomType, tendingEmpId)
VALUES (1005, '103', 'Patient Room', 105);


-- Update each patient's room number
UPDATE patients SET roomNum = '101'   WHERE patientId = 1001;
UPDATE patients SET roomNum = '102'   WHERE patientId = 1002;
UPDATE patients SET roomNum = 'ICU-1' WHERE patientId = 1003;
UPDATE patients SET roomNum = 'OR-1'  WHERE patientId = 1004;
UPDATE patients SET roomNum = '103'   WHERE patientId = 1005;


-- Insert one billing record for each patient
INSERT INTO billing (patId, amount, treatment)
VALUES (1001, 1800.00, 'Medication and blood pressure monitoring');

INSERT INTO billing (patId, amount, treatment)
VALUES (1002, 4200.00, 'Cast application and X-ray');

INSERT INTO billing (patId, amount, treatment)
VALUES (1003, 3750.00, 'Antibiotics and oxygen therapy');

INSERT INTO billing (patId, amount, treatment)
VALUES (1004, 5100.00, 'Appendectomy and post-operative care');

INSERT INTO billing (patId, amount, treatment)
VALUES (1005, 1200.00, 'Pain management and observation');


COMMIT;


-- Display each table
SELECT * FROM employees ORDER BY empId;
SELECT * FROM doctors ORDER BY docId;
SELECT * FROM patients ORDER BY patientId;
SELECT * FROM rooms ORDER BY roomNum;
SELECT * FROM billing ORDER BY patId;


-- Display patients together with their doctor, caregiver, and room
SELECT
    p.patientId,
    p.firstName AS patientFirstName,
    p.lastName AS patientLastName,
    p.disease,
    p.ssn,
    p.phoneNum,
    p.treatment,
    p.daysIn,
    d.firstName AS doctorFirstName,
    d.lastName AS doctorLastName,
    e.firstName AS caregiverFirstName,
    e.lastName AS caregiverLastName,
    r.roomNum,
    r.roomType
FROM patients p
LEFT JOIN doctors d
    ON p.docId = d.docId
LEFT JOIN employees e
    ON p.careEmpId = e.empId
LEFT JOIN rooms r
    ON p.patientId = r.patientId
ORDER BY p.patientId;
