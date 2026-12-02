CREATE TABLE employees (
  empId  NUMBER(6)  CONSTRAINT pk_employees PRIMARY KEY,
  firstName  VARCHAR2(40)  NOT NULL,
  lastName VARCHAR(40)  NOT NULL,
  occupation  VARCHAR2(40)  NOT NULL
);
