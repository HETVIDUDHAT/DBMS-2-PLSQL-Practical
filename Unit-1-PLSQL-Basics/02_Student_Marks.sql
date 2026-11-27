SET SERVEROUTPUT ON;

DECLARE
    v_stud_id NUMBER := &stud_id;
    v_name STUDENT_MARKS.STUD_NAME%TYPE;
    v_m1 NUMBER;
    v_m2 NUMBER;
    v_m3 NUMBER;
    v_m4 NUMBER;
    v_m5 NUMBER;
    v_total NUMBER;
    v_percentage NUMBER;
    v_grade VARCHAR2(5);

BEGIN

    SELECT STUD_NAME, M1, M2, M3, M4, M5
    INTO v_name, v_m1, v_m2, v_m3, v_m4, v_m5
    FROM STUDENT_MARKS
    WHERE STUD_ID = v_stud_id;

    v_total := v_m1 + v_m2 + v_m3 + v_m4 + v_m5;

    v_percentage := v_total / 5;

    IF v_percentage >= 90 THEN
        v_grade := 'A+';

    ELSIF v_percentage >= 80 THEN
        v_grade := 'A';

    ELSIF v_percentage >= 70 THEN
        v_grade := 'B';

    ELSIF v_percentage >= 60 THEN
        v_grade := 'C';

    ELSIF v_percentage >= 50 THEN
        v_grade := 'D';

    ELSE
        v_grade := 'F';

    END IF;

    UPDATE STUDENT_MARKS
    SET TOTAL = v_total,
        PERCENTAGE = v_percentage,
        GRADE = v_grade
    WHERE STUD_ID = v_stud_id;

    DBMS_OUTPUT.PUT_LINE('Student ID = ' || v_stud_id);
    DBMS_OUTPUT.PUT_LINE('Student Name = ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Total = ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage = ' || v_percentage || '%');
    DBMS_OUTPUT.PUT_LINE('Grade = ' || v_grade);

    COMMIT;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student ID not found.');

END;
/
