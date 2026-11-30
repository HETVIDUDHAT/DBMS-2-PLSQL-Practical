SET SERVEROUTPUT ON;

CREATE TABLE NEWSTAFF (
    SID       NUMBER,
    SName     VARCHAR2(50),
    DName     NUMBER,
    Gender    VARCHAR2(10),
    Age       NUMBER,
    BasicPay  NUMBER
);

CREATE OR REPLACE TRIGGER STAFF_INSERT_TRIGGER
AFTER INSERT
ON STAFF
FOR EACH ROW
BEGIN
    INSERT INTO NEWSTAFF
    (
        SID,
        SName,
        DName,
        Gender,
        Age,
        BasicPay
    )
    VALUES
    (
        :NEW.SID,
        :NEW.SName,
        :NEW.DName,
        :NEW.Gender,
        :NEW.Age,
        :NEW.BasicPay
    );
END;
/
