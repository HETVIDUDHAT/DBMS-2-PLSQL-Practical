SET SERVEROUTPUT ON;

DECLARE

    CURSOR c_staff(p_dept NUMBER) IS
        SELECT SID, SName, BasicPay
        FROM STAFF
        WHERE DName = p_dept
        ORDER BY SID;

    v_hra       NUMBER;
    v_da        NUMBER;
    v_medical   NUMBER;
    v_pf        NUMBER;
    v_grosspay  NUMBER;
    v_total     NUMBER;

BEGIN

    FOR dept_rec IN
    (
        SELECT DISTINCT DName
        FROM STAFF
        ORDER BY DName
    )
    LOOP

        v_total := 0;

        DBMS_OUTPUT.PUT_LINE(
            'Department Number : ' || dept_rec.DName
        );

        DBMS_OUTPUT.PUT_LINE(
            '================================='
        );

        FOR staff_rec IN c_staff(dept_rec.DName)
        LOOP

            v_hra := staff_rec.BasicPay * 15 / 100;
            v_da := staff_rec.BasicPay * 50 / 100;
            v_medical := 500;
            v_pf := staff_rec.BasicPay * 10 / 100;

            v_grosspay :=
                staff_rec.BasicPay
                + v_da
                + v_hra
                + v_medical
                - v_pf;

            v_total := v_total + v_grosspay;

            DBMS_OUTPUT.PUT_LINE(
                'Staff Name : ' || staff_rec.SName
            );

            DBMS_OUTPUT.PUT_LINE(
                'Basic Pay  : ' || staff_rec.BasicPay
            );

            DBMS_OUTPUT.PUT_LINE(
                'Gross Pay  : ' || v_grosspay
            );

            DBMS_OUTPUT.PUT_LINE(
                '---------------------------------'
            );

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            'Department Total Gross Pay : ' || v_total
        );

        DBMS_OUTPUT.PUT_LINE('');

    END LOOP;

END;
/
