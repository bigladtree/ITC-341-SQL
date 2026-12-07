spool U:\F26-ITC341\ITC341_FinalProject\finalLog.txt


set echo on;
-- VV note: will truncate Patients if all attributes are selected at once VV
SET WRAP OFF
SET LINESIZE 3000

-- Create all tables

drop table Employees cascade constraints;
CREATE TABLE Employees (
    empId       NUMBER(6) PRIMARY KEY,
    firstName   VARCHAR2(40) NOT NULL,
    lastName    VARCHAR2(40) NOT NULL,
    occupation  VARCHAR2(40) NOT NULL
);

drop table Doctors cascade constraints;
CREATE TABLE Doctors (
    docId       NUMBER(6) PRIMARY KEY,
    firstName   VARCHAR2(40) NOT NULL,
    lastName    VARCHAR2(40) NOT NULL,
    ssn         VARCHAR2(11) UNIQUE
);

drop table Patients cascade constraints;
CREATE TABLE Patients (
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
    careEmpId   NUMBER(6)
);

drop table Rooms cascade constraints;
CREATE TABLE Rooms (
    patientId      NUMBER(8) PRIMARY KEY,
    roomNum        VARCHAR2(10) NOT NULL UNIQUE,
    roomType       VARCHAR2(30) NOT NULL,
    tendingEmpId   NUMBER(6)
);

drop table Billing cascade constraints;
CREATE TABLE Billing (
    patId       NUMBER(8) PRIMARY KEY,
    amount      NUMBER(10,2) NOT NULL,
    treatment   VARCHAR2(200)
);


-- Insert sample data
INSERT INTO Employees VALUES (101, 'Ava', 'Patel', 'Nurse');

INSERT INTO Employees VALUES (102, 'Noah', 'Brooks', 'Phlebotomist');

INSERT INTO Employees VALUES (103, 'Chris', 'Smith', 'Intern');

INSERT INTO Employees VALUES (104, 'Matthew', 'Marshall', 'Scrub Tech');

INSERT INTO Employees VALUES (105, 'Lisa', 'Walters', 'Resident');



INSERT INTO Doctors VALUES (201, 'Leah', 'Morgan', '201-22-3301');

INSERT INTO Doctors VALUES (202, 'Rachel', 'Bailey', '202-22-4718');

INSERT INTO Doctors VALUES (203, 'Lucia', 'Caminos', '203-51-1801');

INSERT INTO Doctors VALUES (204, 'Robert', 'Parks', '204-90-0924');

INSERT INTO Doctors VALUES (205, 'Jason', 'Duval', '205-41-4810');


-- roomNum is NULL for now because the Rooms table refers to Patients
INSERT INTO Patients VALUES (1001, 'Olivia', 'Diaz', 'Hypertension', '222-33-4401', '212-555-1001', NULL, 'Medication and blood pressure monitoring', 4, 201, 101);

INSERT INTO Patients VALUES (1002, 'Liam', 'Turner', 'Fracture', '222-33-4402', '212-555-1002', NULL, 'Cast application and X-ray', 6, 202, 102);

INSERT INTO Patients VALUES (1003, 'Emma', 'Wilson', 'Pneumonia', '222-33-4403', '212-555-1003', NULL, 'Antibiotics and oxygen therapy', 5, 203, 103);

INSERT INTO Patients VALUES (1004, 'Mason', 'Brooks', 'Appendicitis', '222-33-4404', '212-555-1004', NULL, 'Appendectomy and post-operative care', 3, 204, 104);

INSERT INTO Patients VALUES (1005, 'Sophia', 'Bennett', 'Migraine', '222-33-4405', '212-555-1005', NULL, 'Pain management and observation', 2, 205, 105);



INSERT INTO Rooms VALUES (1001, '101', 'Patient Room', 101);

INSERT INTO Rooms VALUES (1002, '102', 'Patient Room', 102);

INSERT INTO Rooms VALUES (1003, 'ICU-1', 'ICU', 103);

INSERT INTO Rooms VALUES (1004, 'OR-1', 'Operating Theater', 104);

INSERT INTO Rooms VALUES (1005, '103', 'Patient Room', 105);


-- Update each patient's room number
UPDATE Patients SET roomNum = '101'   WHERE patientId = 1001;
UPDATE Patients SET roomNum = '102'   WHERE patientId = 1002;
UPDATE Patients SET roomNum = 'ICU-1' WHERE patientId = 1003;
UPDATE Patients SET roomNum = 'OR-1'  WHERE patientId = 1004;
UPDATE Patients SET roomNum = '103'   WHERE patientId = 1005;


-- Insert one Billing record for each patient
INSERT INTO Billing VALUES (1001, 1800.00, 'Medication and blood pressure monitoring');

INSERT INTO Billing VALUES (1002, 4200.00, 'Cast application and X-ray');

INSERT INTO Billing VALUES (1003, 3750.00, 'Antibiotics and oxygen therapy');

INSERT INTO Billing VALUES (1004, 5100.00, 'Appendectomy and post-operative care');

INSERT INTO Billing VALUES (1005, 1200.00, 'Pain management and observation');


COMMIT;


-- Display each table
SELECT * FROM Employees ORDER BY empId;
SELECT * FROM Doctors ORDER BY docId;
SELECT * FROM Patients ORDER BY patientId;
SELECT * FROM Rooms ORDER BY roomNum;
SELECT * FROM Billing ORDER BY patId;


-- Display Patients together with their doctor, caregiver, and room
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
FROM Patients p
LEFT JOIN Doctors d
    ON p.docId = d.docId
LEFT JOIN Employees e
    ON p.careEmpId = e.empId
LEFT JOIN Rooms r
    ON p.patientId = r.patientId
ORDER BY p.patientId;

spool off;
