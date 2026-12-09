--1. Debido a problemas presupuestarios, el departamento de recursos humanos necesita un informe que muestre el apellido y el salario de los empleados que ganan m?s de 12000--
SELECT
    LAST_NAME,
    SALARY
FROM EMPLOYEES
WHERE SALARY > 12000;


--2. Cree un informe que muestre el apellido y el n?mero de departamento para el n?mero de empleado 176--
SELECT
    LAST_NAME,
    DEPARTMENT_ID
FROM EMPLOYEES
WHERE EMPLOYEE_ID LIKE 176;


--3.Listar el apellido y el salario de todos los empleados cuyo salario no est? en el rango de 5000 a 12000--
SELECT
    LAST_NAME,
    SALARY
FROM EMPLOYEES
WHERE SALARY NOT BETWEEN 5000 AND 12000;


--4. Cree un informe para mostrar el apellido, la identificaci?n del trabajo y la fecha de inicio de los empleados cuyos apellidos son Matos y Taylor--
SELECT
    LAST_NAME,
    EMPLOYEE_ID,
    HIRE_DATE
FROM EMPLOYEES
WHERE LAST_NAME IN ('Matos', 'Taylor');


--5. Mostrar el apellido y el n?mero de departamento de todos los empleados en los departamentos 20 o 50 en orden alfab?tico ascendente por nombre--
SELECT
    LAST_NAME,
    DEPARTMENT_ID
FROM EMPLOYEES
WHERE DEPARTMENT_ID IN (20, 50)
ORDER BY FIRST_NAME ASC;


--6. Mostrar el apellido y el salario de los empleados que ganan entre 5000 y 12000, y est?n en el departamento 20 o 50--
SELECT
    LAST_NAME,
    SALARY
FROM EMPLOYEES
WHERE (SALARY BETWEEN 5000 AND 12000) AND DEPARTMENT_ID IN (20, 50);


--7. El departamento de recursos humanos necesita un informe que muestre el apellido y la fecha de contrataci?n de todos los empleados que fueron contratados en 1994--
SELECT
    LAST_NAME,
    HIRE_DATE
FROM EMPLOYEES
WHERE HIRE_DATE BETWEEN '01/01/1994' AND '31/12/1994';


--8. Cree un informe para mostrar el apellido y el t?tulo del trabajo de todos los empleados que no tienen un administrador--
SELECT
    LAST_NAME,
    JOB_ID
FROM EMPLOYEES
WHERE MANAGER_ID IS NULL;


--9. Muestra el apellido, el salario y la comisi?n de todos los empleados que ganan comisiones. Clasifica los datos en orden descendente de salario y comisiones--
SELECT
    LAST_NAME,
    SALARY,
    COMMISSION_PCT
FROM EMPLOYEES
WHERE COMMISSION_PCT IS NOT NULL
ORDER BY SALARY DESC, COMMISSION_PCT DESC;


/**10. Los miembros del departamento de recursos humanos quieren un informe que muestre el apellido y el salario de los empleados que ganan m?s de una cantidad que
el usuario especifica despu?s de introducirlo por pantalla (utilizar ampersand &)*/
SELECT
    LAST_NAME,
    SALARY
FROM EMPLOYEES
WHERE SALARY > '&_';


/**11.	Cree una consulta que solicite por pantalla al usuario una ID de manager y genere la ID de empleado, el apellido, el salario y el departamento para los 
empleados de ese manager. Ordenar el informe por una columna que se introduzca por pantalla. Puede probar los datos con los siguientes valores: manager ID = 103,
ordenado por last name manager ID = 201, ordenado por salary manager ID = 124, ordenado por employee ID*/
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    SALARY,
    DEPARTMENT_ID
FROM EMPLOYEES
WHERE MANAGER_ID LIKE '&_'
ORDER BY EMPLOYEE_ID ASC;


--12.	Mostrar todos los apellidos de los empleados en los que la tercera letra del nombre es a--
SELECT
    LAST_NAME
FROM EMPLOYEES
WHERE LAST_NAME LIKE '__a%';


--13. Muestra los apellidos de todos los empleados que tienen tanto una como una e en sus apellidos--
SELECT
    LAST_NAME
FROM EMPLOYEES
WHERE LAST_NAME LIKE '_e%' OR LAST_NAME LIKE 'E%' OR LAST_NAME LIKE '%e'; 


/**14. Muestre el apellido, el trabajo y el salario de todos los empleados cuyo trabajo (job_id) sea el de un representante de ventas o el de un dependiente
('SA_REP' o 'ST_CLERK'), y cuyo salario no sea igual a 2500, 3500 o 7000*/
SELECT
    LAST_NAME,
    JOB_ID,
    SALARY
FROM EMPLOYEES
WHERE (JOB_ID IN ('SA_REP', 'ST_CLERK')) AND SALARY NOT IN (2500, 3500, 7000);


--15. Mostrar el apellido, el salario y la comisi?n de todos los empleados cuyo importe de comisi?n sea del 20%--
SELECT
    LAST_NAME,
    SALARY,
    COMMISSION_PCT
FROM EMPLOYEES
WHERE COMMISSION_PCT LIKE 0.2;


--16. Mostrar las columnas de jobs donde el salario mínimo es mayor que 10000--
SELECT
    JOB_ID
FROM EMPLOYEES
GROUP BY JOB_ID
HAVING MIN(SALARY) > 10000;


--17. Mostrar first_name y hire_Date de los empleados que son IT Programmer IT_PROG o Sales Man SA_MAN--
SELECT
    FIRST_NAME,
    HIRE_DATE
FROM EMPLOYEES
WHERE JOB_ID IN ('IT_PROG', 'SA_MAN');


--18. Mostrar empleados que ingresaron después del 10 de enero de 2008--
SELECT *
FROM EMPLOYEES
WHERE HIRE_DATE > '10/01/2008';


--19. Mostrar los detalles de los empleados con id 150 o 160--
SELECT *
FROM EMPLOYEES
WHERE EMPLOYEE_ID IN (150, 160);


--20. Mostrar first_name, salary, commission_pct y hire_date de los empleados con salario menor a 10000--
SELECT
    FIRST_NAME,
    SALARY,
    COMMISSION_PCT,
    HIRE_DATE
FROM EMPLOYEES
WHERE SALARY < 10000;


--21. Mostrar job_title, la diferencia entre el salario mínimo y máximo para los jobs con max_salary en el rango de 10000 a 20000--
SELECT
    JOB_TITLE,
    (MAX_SALARY - MIN_SALARY) AS "DIFERENCIA MAX-MIN"
FROM JOBS
WHERE MAX_SALARY BETWEEN 10000 AND 20000;


--22. Mostrar los detalles de los jobs en orden descendente por title--
SELECT *
FROM JOBS
ORDER BY JOB_TITLE DESC;


--23. Mostrar el nombre completo de los empleados cuyo first_name o last_name comience con A--
SELECT
    FIRST_NAME || ' ' || LAST_NAME AS "NOMBRE COMPLETO"
FROM EMPLOYEES
WHERE (FIRST_NAME LIKE 'A%') OR (LAST_NAME LIKE 'A%');


--24. Mostrar los datos de los nombres de departamentos que contienen una m--
SELECT *
FROM DEPARTMENTS
WHERE (DEPARTMENT_NAME LIKE 'M%') OR (DEPARTMENT_NAME LIKE '%m') OR (DEPARTMENT_NAME LIKE '%m%');


--25. Mostrar los datos de los empleados cuyo commission_pct es nulo, tienen un salario en el rango de 5000 y 10000 y su departamento--
SELECT *
FROM EMPLOYEES
WHERE (COMMISSION_PCT IS NULL) AND (SALARY BETWEEN 5000 AND 10000);