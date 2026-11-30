SET SERVEROUTPUT ON;

DECLARE

    v_dno NUMBER := 10;
    v_count NUMBER := 0;

    e_dept_not_available EXCEPTION;

    CURSOR c_staff IS
        SELECT SID, SName, DName, Gender, Age, BasicPay
        FROM STAFF
        WHERE DName = v_dno;

BEGIN

    FOR staff_rec IN c_staff
    LOOP

        INSERT INTO STAFF_BACKUP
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
            staff_rec.SID,
            staff_rec.SName,
            staff_rec.DName,
            staff_rec.Gender,
            staff_rec.Age,
            staff_rec.BasicPay
        );

        v_count := v_count + 1;

    END LOOP;

    IF v_count = 0 THEN
        RAISE e_dept_not_available;
    END IF;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        v_count || ' staff record(s) inserted into STAFF_BACKUP.'
    );

EXCEPTION

    WHEN e_dept_not_available THEN

        DBMS_OUTPUT.PUT_LINE(
            'DEPT_NOT_AVAILABLE: No staff records found for department number '
            || v_dno
        );

END;
/
