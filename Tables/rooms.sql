CREATE TABLE Rooms (
    patientId      NUMBER(8) PRIMARY KEY,
    roomNum        VARCHAR2(10) NOT NULL UNIQUE,
    roomType       VARCHAR2(30) NOT NULL,
    tendingEmpId   NUMBER(6)
);
