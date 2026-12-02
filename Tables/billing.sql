CREATE TABLE billing (
  patId   NUMBER(8)  CONSTRAINT pk_billing PRIMARY KEY,
  amount  NUMBER(10,2) NOT NULL,
  treatment VARCHAR2(200),

  CONSTRAINT ck_billing_amount
    CHECK (amount >= 0),

    CONSTRAINT fk_billing_patient
      FOREIGN KEY (patId) REFERENCES patients (patientId)
  );
