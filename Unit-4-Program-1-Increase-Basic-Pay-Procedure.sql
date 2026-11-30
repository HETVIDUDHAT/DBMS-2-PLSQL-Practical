SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE INCREASE_BASIC_PAY
(
    p_dept_no IN NUMBER,
    p_percent IN NUMBER
)
IS
BEGIN

    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * p_percent / 100)
    WHERE DName = p_dept_no;

    IF SQL%ROWCOUNT > 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            SQL%ROWCOUNT || ' staff member(s) found.'
        );

        DBMS_OUTPUT.PUT_LINE(
            'Basic pay increased by ' || p_percent ||
            '% for department number ' || p_dept_no
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'No staff members found in department number ' ||
            p_dept_no
        );

    END IF;

    COMMIT;

END;
/
