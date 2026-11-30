SELECT a.employee_id AS 사번,
       a.emp_name AS 사원명,
       c.job_title AS JOB명칭,
       b.start_date AS JOB시작일자,
       b.end_date AS JOB종료일자,
       d.department_name AS JOB수행부서명
FROM employees a, job_history b, jobs c, departments d
WHERE a.employee_id = b.employee_id
AND b.job_id = c.job_id
AND b.department_id = d.department_id
AND a.employee_id = 101;


SELECT a.employee_id, a.emp_name,
       b.job_id, b.department_id
FROM employees a, job_history b
WHERE a.employee_id = b.employee_id(+)
AND a.department_id = b.department_id(+);



SELECT a.employee_id, a.emp_name, b.job_id
FROM employees a, job_history b
WHERE a.employee_id = b.employee_id(+)
AND b.job_id(+) IN ('IT_PROG');


SELECT a.department_id, a.department_name
FROM departments a
INNER JOIN employees b
    ON a.department_id = b.department_id
WHERE b.salary > 3000
ORDER BY a.department_name;



SELECT a.department_id, a.department_name
FROM departments a
WHERE a.department_id IN (
    SELECT b.department_id
    FROM job_history b
);


WITH sales_data AS (
    SELECT SUBSTR(s.sales_month, 1, 4) AS sales_year,
           e.employee_id,
           e.emp_name,
           SUM(s.amount_sold) AS total_sales
    FROM sales s, customers c, countries co, employees e
    WHERE s.cust_id = c.cust_id
    AND c.country_id = co.country_id
    AND s.employee_id = e.employee_id
    AND co.country_name = 'Italy'
    GROUP BY SUBSTR(s.sales_month, 1, 4),
             e.employee_id, e.emp_name
)
SELECT a.sales_year AS 연도,
       a.emp_name AS 최대매출사원명,
       a.total_sales AS 최대매출액,
       b.emp_name AS 최소매출사원명,
       b.total_sales AS 최소매출액
FROM sales_data a, sales_data b
WHERE a.sales_year = b.sales_year
AND a.total_sales = (
    SELECT MAX(total_sales)
    FROM sales_data
    WHERE sales_year = a.sales_year
)
AND b.total_sales = (
    SELECT MIN(total_sales)
    FROM sales_data
    WHERE sales_year = b.sales_year
)
ORDER BY a.sales_year;










