SET SERVEROUTPUT ON;

CREATE TABLE STAFF (
    SID       NUMBER PRIMARY KEY,
    SName     VARCHAR2(50),
    DName     VARCHAR2(50),
    Gender    VARCHAR2(10),
    Age       NUMBER,
    BasicPay  NUMBER
);

INSERT INTO STAFF
(SID, SName, DName, Gender, Age, BasicPay)
VALUES
(101, 'Rahul', 'Computer', 'Male', 25, 30000);

COMMIT;

DECLARE
    v_sid       NUMBER := 101;
    v_sname     STAFF.SName%TYPE;
    v_dname     STAFF.DName%TYPE;
    v_gender    STAFF.Gender%TYPE;
    v_age       STAFF.Age%TYPE;
    v_basicpay  STAFF.BasicPay%TYPE;

    v_hra       NUMBER;
    v_da        NUMBER;
    v_medical   NUMBER := 500;
    v_pf        NUMBER;
    v_grosspay  NUMBER;

BEGIN

    SELECT SName, DName, Gender, Age, BasicPay
    INTO v_sname, v_dname, v_gender, v_age, v_basicpay
    FROM STAFF
    WHERE SID = v_sid;

    v_hra := v_basicpay * 15 / 100;
    v_da := v_basicpay * 50 / 100;
    v_pf := v_basicpay * 10 / 100;

    v_grosspay :=
        v_basicpay + v_da + v_hra + v_medical - v_pf;

    DBMS_OUTPUT.PUT_LINE('Staff ID    : ' || v_sid);
    DBMS_OUTPUT.PUT_LINE('Staff Name  : ' || v_sname);
    DBMS_OUTPUT.PUT_LINE('Department  : ' || v_dname);
    DBMS_OUTPUT.PUT_LINE('Gender      : ' || v_gender);
    DBMS_OUTPUT.PUT_LINE('Age         : ' || v_age);
    DBMS_OUTPUT.PUT_LINE('Basic Pay   : ' || v_basicpay);
    DBMS_OUTPUT.PUT_LINE('HRA         : ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('DA          : ' || v_da);
    DBMS_OUTPUT.PUT_LINE('Medical     : ' || v_medical);
    DBMS_OUTPUT.PUT_LINE('PF          : ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('Gross Pay   : ' || v_grosspay);

END;
/
