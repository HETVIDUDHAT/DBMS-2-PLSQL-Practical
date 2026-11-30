SET SERVEROUTPUT ON;

BEGIN

    FOR staff_rec IN
    (
        SELECT SName, BasicPay
        FROM
        (
            SELECT SName, BasicPay
            FROM STAFF
            ORDER BY BasicPay DESC
        )
        WHERE ROWNUM <= 3
    )
    LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Staff Name : ' || staff_rec.SName
        );

        DBMS_OUTPUT.PUT_LINE(
            'Basic Pay  : ' || staff_rec.BasicPay
        );

        DBMS_OUTPUT.PUT_LINE(
            '-----------------------------'
        );

    END LOOP;

END;
/
