SET SERVEROUTPUT ON;

CREATE TABLE STUDENT_MARKS (
    Stud_ID     NUMBER PRIMARY KEY,
    Stud_Name   VARCHAR2(50),
    M1          NUMBER,
    M2          NUMBER,
    M3          NUMBER,
    M4          NUMBER,
    M5          NUMBER,
    Total       NUMBER,
    Percentage  NUMBER(5,2),
    Grade       VARCHAR2(2)
);

INSERT INTO STUDENT_MARKS
(Stud_ID, Stud_Name, M1, M2, M3, M4, M5)
VALUES
(101, 'Hetvi', 85, 78, 92, 88, 80);

COMMIT;

DECLARE
    v_stud_id    NUMBER := 101;
    v_name       STUDENT_MARKS.Stud_Name%TYPE;
    v_m1         STUDENT_MARKS.M1%TYPE;
    v_m2         STUDENT_MARKS.M2%TYPE;
    v_m3         STUDENT_MARKS.M3%TYPE;
    v_m4         STUDENT_MARKS.M4%TYPE;
    v_m5         STUDENT_MARKS.M5%TYPE;

    v_total      NUMBER;
    v_percentage NUMBER;
    v_grade      VARCHAR2(2);

BEGIN

    SELECT Stud_Name, M1, M2, M3, M4, M5
    INTO v_name, v_m1, v_m2, v_m3, v_m4, v_m5
    FROM STUDENT_MARKS
    WHERE Stud_ID = v_stud_id;

    v_total := v_m1 + v_m2 + v_m3 + v_m4 + v_m5;

    v_percentage := v_total / 5;

    IF v_percentage >= 90 THEN
        v_grade := 'A+';

    ELSIF v_percentage >= 80 THEN
        v_grade := 'A';

    ELSIF v_percentage >= 70 THEN
        v_grade := 'B+';

    ELSIF v_percentage >= 60 THEN
        v_grade := 'B';

    ELSIF v_percentage >= 50 THEN
        v_grade := 'C';

    ELSIF v_percentage >= 40 THEN
        v_grade := 'D';

    ELSE
        v_grade := 'F';
    END IF;

    UPDATE STUDENT_MARKS
    SET Total = v_total,
        Percentage = v_percentage,
        Grade = v_grade
    WHERE Stud_ID = v_stud_id;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Student ID : ' || v_stud_id);
    DBMS_OUTPUT.PUT_LINE('Name       : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Total      : ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage : ' || v_percentage || '%');
    DBMS_OUTPUT.PUT_LINE('Grade      : ' || v_grade);

END;
/
