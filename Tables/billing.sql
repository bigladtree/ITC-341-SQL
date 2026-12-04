CREATE TABLE billing (
  patId   NUMBER(8)  CONSTRAINT pk_billing PRIMARY KEY,
  amount  NUMBER(10,2) NOT NULL,
  treatment VARCHAR2(200),
);
