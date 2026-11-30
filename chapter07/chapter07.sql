WITH emp_data AS (
    SELECT department_id,
           emp_name,
           ROW_NUMBER() OVER (
               PARTITION BY department_id
               ORDER BY emp_name
           ) AS rn
    FROM employees
    WHERE department_id IS NOT NULL
    AND emp_name IS NOT NULL
)
SELECT department_id,
       LTRIM(SYS_CONNECT_BY_PATH(emp_name, ','), ',') AS empnames
FROM emp_data
WHERE CONNECT_BY_ISLEAF = 1
START WITH rn = 1
CONNECT BY PRIOR department_id = department_id
AND PRIOR rn = rn - 1
ORDER BY department_id;


SELECT employee_id,
       emp_name,
       hire_date,
       LEAD(hire_date) OVER (
           ORDER BY hire_date, employee_id
       ) AS retire_date
FROM employees
WHERE job_id = 'SH_CLERK'
ORDER BY hire_date, employee_id;



SELECT TRUNC(
           (EXTRACT(YEAR FROM SYSDATE)
           - c.cust_year_of_birth) / 10
       ) * 10 || '대' AS 연령대,
       SUM(s.amount_sold) AS 매출금액
FROM sales s, customers c
WHERE s.cust_id = c.cust_id
AND s.sales_month = '200112'
GROUP BY TRUNC(
             (EXTRACT(YEAR FROM SYSDATE)
             - c.cust_year_of_birth) / 10
         )
ORDER BY TRUNC(
             (EXTRACT(YEAR FROM SYSDATE)
             - c.cust_year_of_birth) / 10
         );



SELECT sales_month AS 매출월,
       country_region AS 지역,
       total_sales AS 매출금액
FROM (
    SELECT s.sales_month,
           co.country_region,
           SUM(s.amount_sold) AS total_sales,
           RANK() OVER (
               PARTITION BY s.sales_month
               ORDER BY SUM(s.amount_sold)
           ) AS sales_rank
    FROM sales s, customers c, countries co
    WHERE s.cust_id = c.cust_id
    AND c.country_id = co.country_id
    GROUP BY s.sales_month, co.country_region
)
WHERE sales_rank = 1
ORDER BY sales_month;



WITH loan_data AS (
    SELECT region,
           gubun,
           period,
           SUM(loan_jan_amt) AS total_amt
    FROM kor_loan_status
    GROUP BY region, gubun, period
),
loan_ratio AS (
    SELECT region,
           gubun,
           period,
           total_amt,
           ROUND(
               RATIO_TO_REPORT(total_amt) OVER (
                   PARTITION BY region, period
               ) * 100
           ) AS ratio
    FROM loan_data
)
SELECT region AS 지역,
       gubun AS 대출종류,

       MAX(CASE WHEN period = '201111'
           THEN total_amt || '(' || ratio || '%)' END) AS "201111",

       MAX(CASE WHEN period = '201112'
           THEN total_amt || '(' || ratio || '%)' END) AS "201112",

       MAX(CASE WHEN period = '201210'
           THEN total_amt || '(' || ratio || '%)' END) AS "201210",

       MAX(CASE WHEN period = '201211'
           THEN total_amt || '(' || ratio || '%)' END) AS "201211",

       MAX(CASE WHEN period = '201212'
           THEN total_amt || '(' || ratio || '%)' END) AS "201212",

       MAX(CASE WHEN period = '201310'
           THEN total_amt || '(' || ratio || '%)' END) AS "201310",

       MAX(CASE WHEN period = '201311'
           THEN total_amt || '(' || ratio || '%)' END) AS "201311"

FROM loan_ratio
GROUP BY region, gubun
ORDER BY region, gubun;






