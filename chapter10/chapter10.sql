CREATE TABLE ch10_departments AS
SELECT department_id, department_name
FROM departments;

ALTER TABLE ch10_departments
ADD CONSTRAINT pk_ch10_departments
PRIMARY KEY (department_id);



CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dep_id IN NUMBER,
    p_dep_name IN VARCHAR2,
    p_flag IN VARCHAR2
)
IS
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments
        VALUES (p_dep_id, p_dep_name);

    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dep_name
        WHERE department_id = p_dep_id;

    ELSIF p_flag = 'D' THEN
        DELETE FROM ch10_departments
        WHERE department_id = p_dep_id;
    END IF;

    COMMIT;
END;
/


EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');



SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dep_id IN NUMBER,
    p_dep_name IN VARCHAR2,
    p_flag IN VARCHAR2
)
IS
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments
        VALUES (p_dep_id, p_dep_name);

    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dep_name
        WHERE department_id = p_dep_id;

    ELSIF p_flag = 'D' THEN
        DELETE FROM ch10_departments
        WHERE department_id = p_dep_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('오류 메시지: ' || SQLERRM);
END;
/

EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');




SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dep_id IN NUMBER,
    p_dep_name IN VARCHAR2,
    p_flag IN VARCHAR2
)
IS
    vn_cnt NUMBER;
    e_emp_exists EXCEPTION;

BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments
        VALUES (p_dep_id, p_dep_name);

    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dep_name
        WHERE department_id = p_dep_id;

    ELSIF p_flag = 'D' THEN

        SELECT COUNT(*)
        INTO vn_cnt
        FROM employees
        WHERE department_id = p_dep_id;

        IF vn_cnt > 0 THEN
            RAISE e_emp_exists;
        END IF;

        DELETE FROM ch10_departments
        WHERE department_id = p_dep_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN e_emp_exists THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(
            '해당 부서에 사원이 존재하여 삭제할 수 없습니다.'
        );

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/


EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');




SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dep_id IN NUMBER,
    p_dep_name IN VARCHAR2,
    p_flag IN VARCHAR2
)
IS
    vn_cnt NUMBER;
    e_emp_exists EXCEPTION;

    PRAGMA EXCEPTION_INIT(e_emp_exists, -20000);

BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments
        VALUES (p_dep_id, p_dep_name);

    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dep_name
        WHERE department_id = p_dep_id;

    ELSIF p_flag = 'D' THEN

        SELECT COUNT(*)
        INTO vn_cnt
        FROM employees
        WHERE department_id = p_dep_id;

        IF vn_cnt > 0 THEN
            RAISE e_emp_exists;
        END IF;

        DELETE FROM ch10_departments
        WHERE department_id = p_dep_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN e_emp_exists THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('오류 코드: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE(
            '해당 부서에 사원이 존재하여 삭제할 수 없습니다.'
        );

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/

EXEC ch10_iud_dep_proc(50, NULL, 'D');




SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dep_id IN NUMBER,
    p_dep_name IN VARCHAR2,
    p_flag IN VARCHAR2
)
IS
    vn_cnt NUMBER;

BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments
        VALUES (p_dep_id, p_dep_name);

    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dep_name
        WHERE department_id = p_dep_id;

    ELSIF p_flag = 'D' THEN

        SELECT COUNT(*)
        INTO vn_cnt
        FROM employees
        WHERE department_id = p_dep_id;

        IF vn_cnt > 0 THEN
            RAISE_APPLICATION_ERROR(
                -20000,
                '해당 부서에 사원이 존재하여 삭제할 수 없습니다.'
            );
        END IF;

        DELETE FROM ch10_departments
        WHERE department_id = p_dep_id;
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/


EXEC ch10_iud_dep_proc(50, NULL, 'D');






