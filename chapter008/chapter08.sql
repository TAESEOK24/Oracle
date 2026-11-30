SET SERVEROUTPUT ON;

BEGIN
    FOR i IN 1..9 LOOP
        DBMS_OUTPUT.PUT_LINE('3 * ' || i || ' = ' || 3 * i);
    END LOOP;
END;
/




SET SERVEROUTPUT ON;

DECLARE
    vs_emp_name employees.emp_name%TYPE;
    vs_email employees.email%TYPE;
BEGIN
    SELECT emp_name, email
      INTO vs_emp_name, vs_email
      FROM employees
     WHERE employee_id = 201;

    DBMS_OUTPUT.PUT_LINE('사원명: ' || vs_emp_name);
    DBMS_OUTPUT.PUT_LINE('이메일: ' || vs_email);
END;
/


SET SERVEROUTPUT ON;

DECLARE
    vn_employee_id employees.employee_id%TYPE;
BEGIN
    SELECT MAX(employee_id) + 1
      INTO vn_employee_id
      FROM employees;

    INSERT INTO employees (
        employee_id,
        emp_name,
        email,
        hire_date,
        department_id
    )
    VALUES (
        vn_employee_id,
        'Harrison Ford',
        'HARRIS',
        SYSDATE,
        50
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('신규 사원번호: ' || vn_employee_id);
END;
/















