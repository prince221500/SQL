


CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Job_Title VARCHAR(50),
    Salary DECIMAL(10,2),
    Hire_Date DATE,
    Dept_ID INT
);


INSERT INTO Employees VALUES (7369, 'Smith', 'Clerk', 800.00, TO_DATE('1980-12-17', 'YYYY-MM-DD'), 20);
INSERT INTO Employees VALUES (7499, 'Allen', 'Salesman', 1600.00, TO_DATE('1981-02-20', 'YYYY-MM-DD'), 30);
INSERT INTO Employees VALUES (7521, 'Ward', 'Salesman', 1250.00, TO_DATE('1981-02-22', 'YYYY-MM-DD'), 30);
INSERT INTO Employees VALUES (7566, 'Jones', 'Manager', 2975.00, TO_DATE('1981-04-02', 'YYYY-MM-DD'), 20);
INSERT INTO Employees VALUES (7654, 'Martin', 'Salesman', 1250.00, TO_DATE('1981-09-28', 'YYYY-MM-DD'), 30);
INSERT INTO Employees VALUES (7698, 'Blake', 'Manager', 2850.00, TO_DATE('1981-05-01', 'YYYY-MM-DD'), 30);
INSERT INTO Employees VALUES (7782, 'Clark', 'Manager', 2450.00, TO_DATE('1981-06-09', 'YYYY-MM-DD'), 10);
INSERT INTO Employees VALUES (7788, 'Scott', 'Analyst', 3000.00, TO_DATE('1987-04-19', 'YYYY-MM-DD'), 20);
INSERT INTO Employees VALUES (7839, 'King', 'President', 5000.00, TO_DATE('1981-11-17', 'YYYY-MM-DD'), 10);
INSERT INTO Employees VALUES (7844, 'Turner', 'Salesman', 1500.00, TO_DATE('1981-09-08', 'YYYY-MM-DD'), 30);
INSERT INTO Employees VALUES (7876, 'Adams', 'Clerk', 1100.00, TO_DATE('1987-05-23', 'YYYY-MM-DD'), 20);
INSERT INTO Employees VALUES (7900, 'James', 'Clerk', 950.00, TO_DATE('1981-12-03', 'YYYY-MM-DD'), 30);
INSERT INTO Employees VALUES (7902, 'Ford', 'Analyst', 3000.00, TO_DATE('1981-12-03', 'YYYY-MM-DD'), 20);
INSERT INTO Employees VALUES (7934, 'Miller', 'Clerk', 1300.00, TO_DATE('1982-01-23', 'YYYY-MM-DD'), 10);







--Q1 WAQTD THE ANNUAL SALARY OF THE EMPLOYEE WHOS NAME IS SMITH
SELECT Salary * 12 AS Annual_Salary 
FROM Employees 
WHERE Name = 'Smith';

--Q2 WAQTD NAME OF THE EMPLOYEES WORKING AS CLERK
SELECT Name 
FROM Employees 
WHERE Job_Title = 'Clerk';

--Q3 WAQTD THE SALARY OF THE EMPLOYEES WORKING AS SALESMAN
SELECT Salary 
FROM Employees 
WHERE Job_Title = 'Salesman';

--Q4 WAQTD DETAILS OF THE EMP WHO EARNS MORE THAN 2000

SELECT * 
FROM Employees 
WHERE Salary > 2000;

-- Q5. WAQTD DETAILS OF THE EMP WHOS NAME IS JONES

SELECT * 
FROM Employees 
WHERE name='JONES';


--Q6. WAQTD DETAILS OF THE EMP WHO WAS HIRED AFTER 01-JAN-81

SELECT * 
FROM Employees 
WHERE Hire_Date > '01-JAN-81';

--Q7. WAQTD NAME AND SAL ALONG WITH HIS ANNUAL SALARY IF THE ANNUAL SALARY IS MORE THAN 12000

SELECT Name, Salary, Salary * 12 AS Annual_Salary
FROM Employees
WHERE (Salary * 12) > 12000;

--Q8. WAQTD EMPNO OF THE EMPLOYEES WHO ARE WORKING IN DEPT 30
SELECT Emp_ID 
FROM Employees 
WHERE Dept_ID = 30;

--Q9. WAQTD ENAME AND HIREDATE IF THEY ARE HIRED BEFORE 1981


SELECT Name, Hire_Date 
FROM Employees
WHERE Hire_Date < '01-JAN-81';

--Q10. WAQTD DETAILS OF THE EMPLOYEES WORKING AS MANAGER
SELECT * 
FROM Employees
WHERE Job_Title = 'Manager';


 --Q11. WAQTD NAME AND SALARY GIVEN TO AN EMPLOYEE IF EMPLOYEE EARNS A COMMISSION OF RUPEES 1400

 SELECT Name, Salary
 FROM Employees
 WHERE Salary = 1400;


 --Q12. WAQTD DETAILS OF EMPLOYEES HAVING COMMISSION MORE THAN SALARY
 SELECT * 
 FROM Employees 
 WHERE Salary < 1400;


 --Q13. WAQTD EMPNO OF EMPLOYEES HIRED BEFORE THE YEAR 87
    SELECT Emp_ID
    FROM Employees
    WHERE Hire_Date < '01-JAN-87';

 --Q14. WAQTD DETAILS OF EMPLOYEES WORKING AS AN ANALYST
SELECT * 
FROM Employees
WHERE Job_Title = 'Analyst';

 --Q15. WAQTD DETAILS OF EMPS EARNING MORE THAN 2000 RUPEES PER MONTH

SELECT * 
FROM Employees
WHERE Salary > 2000;


  


-- 1. WAQTD DETAILS OF THE EMPLOYEES WORKING AS CLERK AND EARNING LESS THAN 1500
SELECT * FROM Employees 
WHERE Job_Title = 'Clerk' 
  AND Salary < 1500;

-- 2. WAQTD NAME AND HIREDATE OF THE EMPLOYEES WORKING AS MANAGER IN DEPT 30
SELECT Name, Hire_Date  FROM Employees
WHERE Job_Title = 'Manager' 
  AND Dept_ID = 30;


/*3. WAQTD DETAILS OF THE EMP ALONG WITH ANNUAL SALARY IF THEY ARE WORKING IN DEPT 30 
AS SALESMAN AND THEIR ANNUAL SALARY HAS TO BE GREATER THAN 14000  */
SELECT Employees.*, (Salary * 12) AS Annual_Salary  FROM Employees 
WHERE Dept_ID = 30 
  AND Job_Title = 'Salesman' 
  AND (Salary * 12) > 14000;

-- 4. WAQTD ALL THE DETAILS OF THE EMP WORKING IN DEPT 30 OR AS ANALYST
SELECT * FROM Employees 
WHERE Dept_ID = 30 
   OR Job_Title = 'Analyst';

-- 5. WAQTD NAMES OF THE EMPMLOYEES WHOS SALARY IS LESS THAN 1100 AND THEIR DESIGNATION IS CLERK
SELECT Name FROM Employees
WHERE Salary < 1100
  AND Job_Title = 'Clerk';




  -- 6. WAQTD Names and Deptno of employees working as CLERK in Dept 10 or 20

  select Name, Dept_ID from Employees 
  where Job_Title = 'Clerk' and (Dept_ID = 10 or Dept_ID = 20);

-- 7. WAQTD Details of employees working as CLERK or MANAGER in Dept 10

SELECT * FROM Employees 
WHERE (Job_Title = 'Clerk' OR Job_Title = 'Manager') AND Dept_ID = 10;

-- 8. WAQTD Names of employees working in Dept 10, 20, 30 and 40
select Name from Employees 
where DEPT_ID =10 or DEPT_ID =20 or DEPT_ID =30 or DEPT_ID =40;
-- where Dept_ID in (10, 20, 30, 40);


-- 9. WAQTD Details of employees with EMPNO 7902 and 7839

select * from Employees 
where Emp_ID =7902 or EMP_ID= 7839;

--where Emp_ID in (7902, 7839);


-- 10. WAQTD Names of employees working as MANAGER or SALESMAN or CLERK
select Name from Employees 
-- where Job_Title in ('Manager', 'Salesman', 'Clerk');
where Job_Title = 'Manager' or Job_Title = 'Salesman' or Job_Title = 'Clerk';

-- 11. WAQTD Details of employees hired after 1981 and before 1987

select * from Employees 
where Hire_Date > '31-DEC-81' and Hire_Date < '01-JAN-87';
-- WHERE Hire_Date BETWEEN '01-JAN-82' AND '31-DEC-86';

-- 12. WAQTD Names of employees earning more than 1250 but less than 3000
select Name from Employees 
where Salary > 1250 and Salary < 3000;

-- 13. WAQTD Names of employees hired after 1981 into Dept 10 or 30
select Name from Employees 
--where Hire_Date > '31-DEC-81' and Dept_ID in (10, 30);
where Hire_Date >= '01-jan-82' and Dept_ID in (10, 30);
-- 14. WAQTD Names of employees along with annual salary for employees working as MANAGER or CLERK in Dept 10 or 30
select Name, (Salary * 12) as Annual_Salary from Employees 
where (Job_Title = 'Manager' or Job_Title = 'Clerk') and Dept_ID in (10, 30);

-- 25. WAQTD All the details along with annual salary if SAL is between 1000 and 4000 and annual salary is more than 15000
select employees.*, (Salary * 12) as Annual_Salary from Employees 
WHERE Salary >= 1000 AND Salary <= 4000  AND (Salary * 12) > 15000;  
--    where Salary between 1000 and 4000 and (Salary * 12) > 15000;

-- 26. WAQTD Details of all employees except the employees working in Dept 10 or 30
select * from Employees 
where Dept_ID not in (10, 30);

-- 27. WAQTD Details of all employees along with annual salary except the employees working as ANALYST or MANAGER
select employees.*, (Salary * 12) as Annual_Salary from Employees 
where Job_Title not IN ('Analyst', 'Manager');
-- where Job_Title != 'Analyst' AND Job_Title != 'Manager';

-- waqd detail of the employees working in dep 10 or 30.
select * from Employees 
where Dept_ID in (10, 30);

-- waqd name of the employees hired during 82
select name from Employees 
where Hire_Date between '01-jan-82' and '31-dec-82';

-- waqd name  and salary of the employees  earning commision

-- waqd name hire date of the employees hired after 82 but before 87.
select name from Employees
where Hire_Date between '01-jan-82' and '31-dec-87';

-- waqd details of the employees working an a saleman and dosen't earnn commision.

-- waqd name salary given to the employees hired during 1999 into dept 10 or 40
select name from Employees 
where Hire_Date between '01-jan-99' and '31-dec-99' or Dept_ID in(10,40);













-- 1. WAQTD number of employees getting salary less than 2000 in Deptno 10.
select count(*) as Number_of_Employees
from Employees
where Salary < 2000 and Dept_ID = 10;

-- 2. WAQTD total salary needed to pay employees working as Clerk.
select sum(Salary) as Total_Salary
from Employees
where Job_Title = 'Clerk';

-- 3. WAQTD average salary needed to pay all employees.
select avg(Salary) as Average_Salary
from Employees;

-- 4. WAQTD number of employees having 'A' as their first character.
select count(*) as Number_of_Employees
from Employees
where Name like 'A%';

-- 5. WAQTD number of employees working as Clerk or Manager.
select count(*) as Number_of_Employees
from Employees
where Job_Title = 'Clerk' or Job_Title = 'Manager';

-- 6. WAQTD total salary needed to pay employees hired in Feb.
select sum(Salary) as Total_Salary
from Employees
where EXTRACT(MONTH FROM Hire_Date) = 2;

-- 7. WAQTD number of employees reporting to 7839 (MGR).
select count(*) as Number_of_Employees
from Employees
where Emp_ID = 7839;

-- 8. WAQTD number of employees getting commission in Deptno 30.
select count(*) as Number_of_Employees
from Employees
where Dept_ID = 30 and Commission is not null;


-- 9. WAQTD average salary, total salary, number of employees, 
-- and maximum salary given to employees working as President.
select avg(Salary)  Average_Salary, sum(Salary)  Total_Salary, count(*) 
 Number_of_Employees, max(Salary)  Maximum_Salary
from Employees
where Job_Title = 'President';

-- 10. WAQTD number of employees having 'A' in their names.
select count(*) as Number_of_Employees
from Employees
where Name like '%A%';

-- 11. WAQTD number of employees and total salary needed to pay the employees who have 2 consecutive 'L's in their names.
select count(*) as Number_of_Employees, sum(Salary) as Total_Salary
from Employees
where Name like '%LL%';

-- 12. WAQTD number of departments present in Employee table.
select count(distinct Dept_ID) as Number_of_Departments
from Employees;

-- 13. WAQTD total salary given to employees working as Clerk in Dept 30.
select sum(Salary) as Total_Salary
from Employees
where Job_Title = 'Clerk' and Dept_ID = 30;

-- 14. WAQTD maximum salary given to the employees working as Analyst.
select max(Salary) as Maximum_Salary
from Employees
where Job_Title = 'Analyst';  

-- 15. WAQTD number of distinct salaries present in Employee table.
select count(distinct Salary) as Number_of_Distinct_Salaries
from Employees; 

-- 16. WAQTD number of jobs present in Employee table.
select count(distinct Job_Title) as Number_of_Jobs
from Employees;

-- 17. WAQTD average salary given to the Clerk.
select avg(Salary) as Average_Salary
from Employees
where Job_Title = 'Clerk';

-- 18. WAQTD minimum salary given to the employees who work in Dept 10 as Manager or a Clerk.
select min(Salary) as Minimum_Salary
from Employees
where Dept_ID = 10 and (Job_Title = 'Manager' or Job_Title = 'Clerk');









-- 1. WAQTD number of employees working in each department except President.
select Dept_ID, count(*) as Number_of_Employees
from Employees
where Job_Title != 'President'
group by Dept_ID;


-- 2. WAQTD total salary needed to pay all the employees in each job.
select Job_Title, sum(Salary) as Total_Salary
from Employees
group by Job_Title;

-- 3. WAQTD number of employees working as Manager in each department.
select Dept_ID, count(*) as Number_of_Managers
from Employees
where Job_Title = 'Manager'
group by Dept_ID;

-- 4. WAQTD average salary needed to pay all the employees in each department excluding the employees of Deptno 20.
select Dept_ID, avg(Salary) as Average_Salary
from Employees
where Dept_ID != 20
group by Dept_ID;

-- 5. WAQTD number of employees having character 'A' in their names in each job.
select Job_Title, count(*) as Number_of_Employees
from Employees
where Name like '%A%'
group by Job_Title;

-- 6. WAQTD number of employees and average salary needed to pay the employees who earn salary greater than 2000 in each department.
select Dept_ID, count(*) as Number_of_Employees, avg(Salary) as Average_Salary
from Employees
where Salary > 2000
group by Dept_ID;

-- 7. WAQTD total salary needed to pay and number of salesmen in each department.
select Dept_ID, sum(Salary) as Total_Salary, count(*) as Number_of_Salesmen
from Employees
where Job_Title = 'Salesman'
group by Dept_ID;

-- 8. WAQTD number of employees with their maximum salaries in each job.
select Job_Title, count(*) as Number_of_Employees, max(Salary) as Maximum_Salary
from Employees
group by Job_Title;



-- 9. WAQTD maximum salaries given to an employee working in each department.
select Dept_ID, max(Salary) as Maximum_Salary
from Employees
group by Dept_ID;

-- 10. WAQTD number of times the salaries have been repe

ated in Employee table.
select Salary, count(*) as Number_of_Times_Repeated
from Employees
group by Salary;




















-- PART 1: BASIC SELECTION QUERIES


-- Q1WAQ TO DISPLAY NAME OF ALL THE EMPLOY.
SELECT Name FROM Employees;

-- Q2 WAQ TO DISPLAY SALARY.
SELECT Salary FROM Employees;

-- Q3 WAQ TO FOR DETAIL OF ALL THE EMPOLY.
SELECT * FROM Employees;

-- Q4 WAQ TO DISPLAY employ name and salary for all.
SELECT Name, Salary FROM Employees;

-- Q5 WAQ TO DISPLAY empoly and desination for all the empoly.
SELECT Name, Designation FROM Employees;

-- Q6 WAQ TO DISPLAY salary and department no.
SELECT Salary, Dept_ID FROM Employees;

-- Q7 WAQ TO DISPLAY employ name , hire daet and designation.
SELECT Name, Hire_Date, Designation FROM Employees;




-- PART 2: QUERIES USING DISTINCT (UNIQUE VALUES)


-- Q8 WAQ TO display diff employ name.
SELECT DISTINCT Name FROM Employees;

-- Q9 WAQ TO display diff salary presenting employ.
SELECT DISTINCT Salary FROM Employees;

-- Q10 WAQ TO display diff employ name and salary.
SELECT DISTINCT Name, Salary FROM Employees;



-- PART 3: ARITHMETIC CALCULATIONS & EXPRESSIONS


-- Q11 WAQ TO display annual salary to display.
SELECT Name, Salary * 12 AS Annual_Salary FROM Employees;

-- Q12 WAQ TO display half term salary of the employ.
SELECT Name, Salary * 6 AS Half_Term_Salary FROM Employees;

-- Q13 WAQ TO display annual salary of employ with hike of 10%.
SELECT Name, (Salary * 12) * 1.10 AS Hiked_Annual_Salary FROM Employees;

-- Q14 WAQ TO display salary with reduction of 15%.
SELECT Name, Salary * 0.85 AS Reduced_Salary FROM Employees;

-- Q15 WAQ TO display salary with hike of 20%.
SELECT Name, Salary * 1.20 AS Hiked_Salary FROM Employees;

-- Q16 WAQ TO display annual salary with bonus of 1000.
SELECT Name, (Salary * 12) + 1000 AS Annual_Sal_With_Bonus FROM Employees;

-- Q17 WAQ TO display annual salary with penalty of 500.
SELECT Name, (Salary * 12) - 500 AS Annual_Sal_With_Penalty FROM Employees;

-- Q18 WAQ TO display detail of the employ along with annual salary.
SELECT Employees.*, Salary * 12 AS Annual_Salary FROM Employees;



-- PART 4: CONDITIONAL FILTERING USING WHERE


-- Q19 WAQ TO display working in department no 20 .
SELECT * FROM Employees 
WHERE Dept_ID = 20;


-- Q20 WAQ TO display detail of the employ who earn more than 1000.
SELECT * FROM Employees 
WHERE Salary > 1000;

-- Q21 WAQ TO display who name is Blake.
SELECT * FROM Employees 
WHERE Name = 'Blake';

-- Q22 WAQ TO display detail of the employ hire on 17-dec-80.
SELECT * FROM Employees 
--WHERE Hire_Date = TO_DATE('1980-12-17', 'YYYY-MM-DD');
where Hire_Date = '17-DEC-80';

-- Q23 WAQ TO display detail hire after 81.
SELECT * FROM Employees 
--WHERE Hire_Date > TO_DATE('1981-12-31', 'YYYY-MM-DD');
where Hire_Date > '31-DEC-81';



