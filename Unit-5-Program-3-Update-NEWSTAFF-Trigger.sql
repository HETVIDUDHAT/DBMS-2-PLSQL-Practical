SET SERVEROUTPUT ON;

CREATE OR REPLACE TRIGGER STAFF_UPDATE_TRIGGER
AFTER UPDATE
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
        :OLD.SID,
        :OLD.SName,
        :OLD.DName,
        :OLD.Gender,
        :OLD.Age,
        :OLD.BasicPay
    );
END;
/
