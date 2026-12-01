--4. Determinar la estructura de la tabla DEPARTMENTS--
DESCRIBE    DEPARTMENTS;


--5. Determinar la estructura de la tabla EMPLOYEES--
DESCRIBE    EMPLOYEES;


--6. Determinar la estructura de la tabla COUNTRIES--
DESCRIBE    COUNTRIES;


--7. Determinar la estructura de la tabla LOCATIONS--
DESCRIBE    LOCATIONS;


--8. Determinar la estructura de la tabla JOBS--
DESCRIBE    JOBS;


--9. Listar todos los registros de employees--
SELECT  *   
FROM    EMPLOYEES;


--10. Listar todos los registros de departments--
SELECT *
FROM DEPARTMENTS;


--11. Listar todos los registros de jobs--
SELECT *
FROM JOBS;


--12. Listar todos los registros de locations--
SELECT *
FROM LOCATIONS;


/*13. El departamento de recursos humanos desea cabeceras de columnas más descriptivas para su informe sobre la tabla employees.
Nombre las cabeceras de columna Emp _id, Employee, Job y Hire Date, respectivamente*/
SELECT 
    EMPLOYEE_ID AS "NÚMERO DE EMPLEADO",
    FIRST_NAME AS "NOMBRE",
    JOB_ID AS "TRABAJO",
    HIRE_DATE AS "FECHA DE CONTRATACIÓN"
FROM EMPLOYEES;


/*14. El departamento de recursos humanos ha solicitado un informe de todos los apellidos de empleados (last_name) y de sus identificadores de puesto (job_id).
Listar el apellido concatenado con el identificador de puesto (separados por un guión) y nombrar la columna “Employee and Title”*/
SELECT
    LAST_NAME || ' - ' || JOB_ID  AS  "EMPLOYEE AND TITLE"
FROM EMPLOYEES;


--15. Listar solo las columnas first name,last name,salary, commission para todos los empleados--
SELECT
    FIRST_NAME,
    LAST_NAME,
    SALARY,
    COMMISSION_PCT
FROM EMPLOYEES;


/*16. Listar employee_id, last name, department id para todos los empleados y renombrar employee id como “ID of the employee”, 
last name como “Name of the employee”, department id como “department ID”*/
SELECT
    EMPLOYEE_ID AS "ID OF THE EMPLOYEE",
    LAST_NAME AS "NAME OF THE EMPLOYEE",
    DEPARTMENT_ID AS "ID OF THE EMPLOYEE"
FROM EMPLOYEES;


--17. Listar el salario junto con el nombre de los empleados--
SELECT
    SALARY,
    FIRST_NAME
FROM EMPLOYEES;


--18. Listar de la tabla countries las columnas country_id y country_name--
SELECT
    COUNTRY_ID,
    COUNTRY_NAME
FROM COUNTRIES;


--19. Listar todos los registros de la tabla regions--
SELECT * 
FROM REGIONS;


--20. Listar las columnas employee_id, start_date y end_date de la tabla Job_history. Renombre dichas columnas como empleado, fecha_inicio, fecha fin respectivamente--
SELECT
    EMPLOYEE_ID AS "EMPLEADO",
    START_DATE AS "FECHA_INICIO",
    END_DATE AS "FECHA FIN"
FROM JOB_HISTORY;


--21. Listar los id de departamentos (department_id) de la tabla departments sin registros repetidos--
SELECT DISTINCT
    DEPARTMENT_ID
FROM DEPARTMENTS;


--22. Listar los id de trabajo (job_id) de la tabla jobs sin registros repetidos--
SELECT DISTINCT
    JOB_ID
FROM JOBS;


--23. Listar las columnas employee_id, job_id, start_date, end_date y calcular el número de días que el empleado es contratado (end_date-start_date), llamar a esta columna dias_contratado--
SELECT
    EMPLOYEE_ID,
    JOB_ID,
    START_DATE,
    END_DATE,
    (END_DATE-START_DATE) AS "DIAS_COTRATADO"
FROM JOB_HISTORY;


--24. Listar el contenido de la tabla DUAL--
SELECT *
FROM DUAL;


--25. Realizar el siguiente cálculo usando la tabla dual: (5*2)+10 y nombrar la columna como Calculo--
SELECT
    (5*2)+10 AS "CÁLCULO"
FROM DUAL;


--26. Calcular y mostrar el sueldo anual de los empleados--
SELECT
    SALARY*12
FROM EMPLOYEES;


--27. Listar los diferentes job_id de empleados--
SELECT DISTINCT
    JOB_ID
FROM EMPLOYEES;


--28. Listar en una única columna el nombre y el job_id de cada empleado. Nombrar la columna Nombre y Codigo de trabajo--
SELECT
    FIRST_NAME || ', ' || JOB_ID AS "NOMBRE Y CÓDIGO DE TRABAJO"
FROM EMPLOYEES;


--29. Mostrar el valor de todos los campos de la tabla empleados en una única columna separados por comas--
SELECT
    EMPLOYEE_ID || ', ' ||
    FIRST_NAME || ', ' ||
    LAST_NAME || ', ' ||
    EMAIL || ', ' ||
    PHONE_NUMBER || ', ' ||
    HIRE_DATE || ', ' ||
    JOB_ID || ', ' ||
    SALARY || ', ' ||
    COMMISSION_PCT || ', ' ||
    MANAGER_ID || ', ' ||
    DEPARTMENT_ID AS "INFORMACIÓN DEL EMPLEADO"
FROM EMPLOYEES;


--30. Mostrar el valor de todos los campos de la tabla departamentos en una única columna separados por comas--
SELECT
    DEPARTMENT_ID || ', ' ||
    DEPARTMENT_NAME || ', ' ||
    MANAGER_ID || ', ' ||
    LOCATION_ID
FROM DEPARTMENTS;