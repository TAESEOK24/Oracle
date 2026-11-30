SET SERVEROUTPUT ON;

DECLARE
    vn_base_num NUMBER := 3;
BEGIN
    FOR i IN REVERSE 1..9
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            vn_base_num || '*' || i || '= ' || vn_base_num * i
        );
    END LOOP;
END;
/



CREATE OR REPLACE FUNCTION my_initcap (
    p_str IN VARCHAR2
)
RETURN VARCHAR2
IS
    vs_result VARCHAR2(32767);
    vs_char VARCHAR2(1 CHAR);
BEGIN
    FOR i IN 1..NVL(LENGTH(p_str), 0)
    LOOP
        vs_char := SUBSTR(p_str, i, 1);

        IF i = 1 OR SUBSTR(p_str, i - 1, 1) = ' ' THEN
            vs_result := vs_result || UPPER(vs_char);
        ELSE
            vs_result := vs_result || LOWER(vs_char);
        END IF;
    END LOOP;

    RETURN vs_result;
END;
/


CREATE OR REPLACE FUNCTION my_last_day (
    p_date IN VARCHAR2
)
RETURN VARCHAR2
IS
    vd_date DATE;
BEGIN
    vd_date := TO_DATE(p_date, 'YYYY-MM-DD');

    RETURN TO_CHAR(LAST_DAY(vd_date), 'YYYY-MM-DD');
END;
/


CREATE TABLE ch09_dept (
    DEPARTMENT_ID NUMBER,
    DEPARTMENT_NAME VARCHAR2(100),
    LEVELS NUMBER
);


CREATE OR REPLACE PROCEDURE my_hier_dept_proc
IS
BEGIN
    DELETE FROM ch09_dept;

    INSERT INTO ch09_dept (
        department_id,
        department_name,
        levels
    )
    SELECT department_id,
           department_name,
           LEVEL
    FROM departments
    START WITH parent_id IS NULL
    CONNECT BY PRIOR department_id = parent_id;

    COMMIT;
END;
/



CREATE OR REPLACE PROCEDURE my_new_job_proc2 (
    p_job_id IN JOBS.JOB_ID%TYPE,
    p_job_title IN JOBS.JOB_TITLE%TYPE,
    p_min_sal IN JOBS.MIN_SALARY%TYPE,
    p_max_sal IN JOBS.MAX_SALARY%TYPE
)
IS
BEGIN
    MERGE INTO jobs a
    USING (
        SELECT p_job_id AS job_id,
               p_job_title AS job_title,
               p_min_sal AS min_salary,
               p_max_sal AS max_salary
        FROM dual
    ) b
    ON (a.job_id = b.job_id)

    WHEN MATCHED THEN
        UPDATE SET
            a.job_title = b.job_title,
            a.min_salary = b.min_salary,
            a.max_salary = b.max_salary,
            a.update_date = SYSDATE

    WHEN NOT MATCHED THEN
        INSERT (
            job_id,
            job_title,
            min_salary,
            max_salary,
            create_date,
            update_date
        )
        VALUES (
            b.job_id,
            b.job_title,
            b.min_salary,
            b.max_salary,
            SYSDATE,
            SYSDATE
        );

    COMMIT;
END;
/

CREATE TABLE ch09_departments AS
SELECT department_id, department_name, parent_id
FROM departments;


SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE my_dept_manage_proc (
    p_department_id IN departments.department_id%TYPE,
    p_department_name IN departments.department_name%TYPE,
    p_parent_id IN departments.parent_id%TYPE,
    p_flag IN VARCHAR2
)
IS
    vn_cnt NUMBER;
BEGIN
    IF p_flag = 'upsert' THEN

        MERGE INTO ch09_departments a
        USING (
            SELECT p_department_id AS department_id,
                   p_department_name AS department_name,
                   p_parent_id AS parent_id
            FROM dual
        ) b
        ON (a.department_id = b.department_id)

        WHEN MATCHED THEN
            UPDATE SET
                a.department_name = b.department_name,
                a.parent_id = b.parent_id

        WHEN NOT MATCHED THEN
            INSERT (
                department_id,
                department_name,
                parent_id
            )
            VALUES (
                b.department_id,
                b.department_name,
                b.parent_id
            );

        DBMS_OUTPUT.PUT_LINE('부서 등록 또는 수정 완료');

    ELSIF p_flag = 'delete' THEN

        SELECT COUNT(*)
        INTO vn_cnt
        FROM employees
        WHERE department_id = p_department_id;

        IF vn_cnt > 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                '해당 부서에 사원이 존재하여 삭제할 수 없습니다.'
            );
        ELSE
            DELETE FROM ch09_departments
            WHERE department_id = p_department_id;

            DBMS_OUTPUT.PUT_LINE('부서 삭제 처리 완료');
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE('잘못된 동작 flag입니다.');
    END IF;

    COMMIT;
END;
/

EXEC my_dept_manage_proc(999, '테스트부서', NULL, 'upsert');

SELECT *
FROM ch09_departments
WHERE department_id = 999;























