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





