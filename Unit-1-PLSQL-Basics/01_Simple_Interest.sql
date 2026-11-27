SET SERVEROUTPUT ON;

DECLARE
    v_principal NUMBER := &principal;
    v_rate NUMBER := &rate;
    v_years NUMBER := &years;
    v_simple_interest NUMBER;
    v_amount NUMBER;
BEGIN
    v_simple_interest :=
        (v_principal * v_rate * v_years) / 100;

    v_amount := v_principal + v_simple_interest;

    DBMS_OUTPUT.PUT_LINE('Principal Amount = ' || v_principal);
    DBMS_OUTPUT.PUT_LINE('Rate = ' || v_rate || '%');
    DBMS_OUTPUT.PUT_LINE('Number of Years = ' || v_years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest = ' || v_simple_interest);
    DBMS_OUTPUT.PUT_LINE('Total Amount = ' || v_amount);
END;
/
