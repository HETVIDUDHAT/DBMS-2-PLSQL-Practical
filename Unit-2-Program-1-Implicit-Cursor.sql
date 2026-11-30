SET SERVEROUTPUT ON;

BEGIN

    UPDATE STAFF
    SET BasicPay = BasicPay + (BasicPay * 10 / 100)
    WHERE DName = 10;

    IF SQL%ROWCOUNT > 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            SQL%ROWCOUNT || ' staff member(s) found.'
        );

        DBMS_OUTPUT.PUT_LINE(
            'Basic pay increased by 10% for department number 10.'
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'No staff members found in department number 10.'
        );

    END IF;

    COMMIT;

END;
/
