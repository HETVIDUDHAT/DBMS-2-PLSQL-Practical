SET SERVEROUTPUT ON;

--------------------------------------------------
-- STUDENT_MARKS TABLE
--------------------------------------------------

CREATE TABLE STUDENT_MARKS
(
    STUD_ID NUMBER PRIMARY KEY,
    STUD_NAME VARCHAR2(50),
    M1 NUMBER,
    M2 NUMBER,
    M3 NUMBER,
    M4 NUMBER,
    M5 NUMBER,
    TOTAL NUMBER,
    PERCENTAGE NUMBER(5,2),
    GRADE VARCHAR2(5)
);

--------------------------------------------------
-- SAMPLE STUDENT DATA
--------------------------------------------------

INSERT INTO STUDENT_MARKS
(STUD_ID, STUD_NAME, M1, M2, M3, M4, M5)
VALUES
(101, 'Rahul', 78, 85, 69, 88, 76);

INSERT INTO STUDENT_MARKS
(STUD_ID, STUD_NAME, M1, M2, M3, M4, M5)
VALUES
(102, 'Hetvi', 92, 87, 95, 90, 88);

INSERT INTO STUDENT_MARKS
(STUD_ID, STUD_NAME, M1, M2, M3, M4, M5)
VALUES
(103, 'Neha', 65, 72, 68, 70, 75);

--------------------------------------------------
-- STAFF TABLE
--------------------------------------------------

CREATE TABLE STAFF
(
    SID NUMBER PRIMARY KEY,
    SNAME VARCHAR2(50),
    DNO NUMBER,
    DNAME VARCHAR2(50),
    GENDER VARCHAR2(10),
    AGE NUMBER,
    BASIC_PAY NUMBER(10,2)
);

--------------------------------------------------
-- SAMPLE STAFF DATA
--------------------------------------------------

INSERT INTO STAFF VALUES
(1, 'Amit', 10, 'HR', 'Male', 30, 25000);

INSERT INTO STAFF VALUES
(2, 'Priya', 10, 'HR', 'Female', 28, 30000);

INSERT INTO STAFF VALUES
(3, 'Raj', 20, 'IT', 'Male', 35, 45000);

INSERT INTO STAFF VALUES
(4, 'Neha', 20, 'IT', 'Female', 29, 40000);

INSERT INTO STAFF VALUES
(5, 'Karan', 30, 'Sales', 'Male', 32, 35000);

INSERT INTO STAFF VALUES
(6, 'Pooja', 30, 'Sales', 'Female', 27, 28000);

INSERT INTO STAFF VALUES
(7, 'Ravi', 20, 'IT', 'Male', 31, 50000);

--------------------------------------------------
-- STAFF_BACKUP TABLE
--------------------------------------------------

CREATE TABLE STAFF_BACKUP
AS
SELECT * FROM STAFF WHERE 1 = 2;

--------------------------------------------------
-- NEWSTAFF TABLE
--------------------------------------------------

CREATE TABLE NEWSTAFF
AS
SELECT * FROM STAFF WHERE 1 = 2;

COMMIT;
