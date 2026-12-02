CREATE TABLE doctors (
  docId  NUMVER(6)  CONSTRAINT pk_doctors PRIMARY KEY,
  firstName VARCHAR2(40)  NOT NULL,
  lastName VARCHAR2(40)  NOT NULL,
  patients VARCHAR2(100),
  ssn  VARCHAR2(11)
);
