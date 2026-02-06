-- 1. List all employees and jobs in Department 30 in descending order by salary
SELECT ENAME, JOB
FROM EMP
WHERE DEPTNO = 30
ORDER BY SAL DESC;

-- 2. Job and department number of employees whose name starts with A and ends with N
SELECT JOB, DEPTNO
FROM EMP
WHERE ENAME LIKE 'A___N';

-- 3. Names starting with S
SELECT ENAME
FROM EMP
WHERE ENAME LIKE 'S%';

-- 4. Names ending with S
SELECT ENAME
FROM EMP
WHERE ENAME LIKE '%S';

-- 5. Dept 10/20/40 OR clerk/salesman/analyst
SELECT ENAME
FROM EMP
WHERE DEPTNO IN (10, 20, 40)
   OR JOB IN ('CLERK','SALESMAN','ANALYST');

-- 6. Employees who earn commission
SELECT EMPNO, ENAME
FROM EMP
WHERE COMM IS NOT NULL;

-- 7. Employee number and total salary
SELECT EMPNO, SAL + NVL(COMM,0) AS TOTAL_SALARY
FROM EMP;

-- 8. Employee number and annual salary
SELECT EMPNO, SAL*12 AS ANNUAL_SALARY
FROM EMP;

-- 9. Clerks earning more than 3000
SELECT ENAME
FROM EMP
WHERE JOB='CLERK' AND SAL>3000;

-- 10. Clerk/Salesman/Analyst earning more than 3000
SELECT ENAME
FROM EMP
WHERE JOB IN ('CLERK','SALESMAN','ANALYST')
AND SAL>3000;

