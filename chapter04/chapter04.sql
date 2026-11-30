SELECT employee_id, emp_name, phone_number,
       '(02)' || SUBSTR(phone_number, 4) AS new_phone_number
FROM employees;

SELECT employee_id AS 사원번호,
       emp_name AS 사원명,
       hire_date AS 입사일자,
       TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) AS 근속년수
FROM employees
WHERE MONTHS_BETWEEN(SYSDATE, hire_date) >= 120
ORDER BY 근속년수 DESC;


SELECT cust_main_phone_number,
       REPLACE(cust_main_phone_number, '-', '/') AS new_phone_number
FROM customers;


SELECT cust_main_phone_number,
       TRANSLATE(
           cust_main_phone_number,
           '0123456789',
           'ABCDEFGHIJ'
       ) AS encrypted_phone
FROM customers;


SELECT cust_id,
       cust_year_of_birth,
       DECODE(
           TRUNC((EXTRACT(YEAR FROM SYSDATE) - cust_year_of_birth) / 10),
           3, '30대',
           4, '40대',
           5, '50대',
           '기타'
       ) AS age_group
FROM customers;


SELECT cust_id,
       cust_year_of_birth,
       CASE
           WHEN cust_year_of_birth IS NULL THEN '미상'
           ELSE
               TO_CHAR(
                   TRUNC((EXTRACT(YEAR FROM SYSDATE)
                   - cust_year_of_birth) / 10) * 10
               ) || '대'
       END AS age_group
FROM customers;


