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