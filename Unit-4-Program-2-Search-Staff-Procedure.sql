SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE SEARCH_STAFF
(
    p_sid     IN NUMBER,
    p_name    OUT VARCHAR2,
    p_message OUT VARCHAR2
)
IS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM STAFF
    WHERE SID = p_sid;

    IF v_count > 0 THEN

        SELECT SName
        INTO p_name
        FROM STAFF
        WHERE SID = p_sid;

        p_message := 'Staff member found successfully.';

    ELSE

        p_name := NULL;

        RAISE_APPLICATION_ERROR(
            -20001,
            'Staff ID ' || p_sid || ' is not present in STAFF table.'
        );

    END IF;

EXCEPTION

    WHEN OTHERS THEN

        p_message := SQLERRM;

END;
/
