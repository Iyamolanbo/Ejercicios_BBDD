--1. Muestra todos los datos de todos los empleados de la tabla EMPLOYEES--
SELECT *
FROM EMPLOYEES;


--2. Obtén el identificador (employee_id), el nombre (first_name), el apellido (last_name) y el salario (salary) de cada empleado--
SELECT
    EMPLOYEE_ID,
    FIRST_NAME,
    LAST_NAME
FROM EMPLOYEES;


--3. Lista los distintos códigos de puesto (job_id) que existen actualmente en la tabla EMPLOYEES sin mostrar duplicados--
SELECT  DISTINCT  
    JOB_ID
FROM EMPLOYEES;


--4. Muestra los distintos identificadores de departamento (department_id) presentes en EMPLOYEES, evitando repeticiones--
SELECT  DISTINCT
    DEPARTMENT_ID
FROM EMPLOYEES;


--5. Calcula el salario anual (salary * 12) de cada empleado mostrando el apellido y el alias "Salario Anual"--
SELECT  
    (SALARY*12) AS "SALARIO ANUAL",
    LAST_NAME
FROM EMPLOYEES;


--6. Muestra el nombre y apellido concatenados en una sola columna con el alias "Nombre Completo", junto con su correo electrónico (email)--
SELECT
    (FIRST_NAME || ' ' || LAST_NAME) AS "NOMBRE COMPLETO",
    EMAIL
FROM EMPLOYEES;


/*7. Calcula el nuevo salario de cada empleado aplicando un incremento del 15 % (salary * 1.15) y muestra el identificador del empleado, su salario actual
y el salario incrementado con el alias "Salario +15%"*/
SELECT
    EMPLOYEE_ID,
    SALARY,
    (SALARY*1.15) AS "SALARIO +15%"
FROM EMPLOYEES;   


--8. Muestra el título del puesto (job_title) y la diferencia entre el salario máximo y el salario mínimo (max_salary - min_salary) en la tabla JOBS, con el alias "Rango Salarial"--
SELECT
    JOB_TITLE,
    (MAX_SALARY - MIN_SALARY) AS "RANGO SALARIAL"
FROM JOBS;


--9. Lista la ciudad (city) y el estado o provincia (state_province) de la tabla LOCATIONS usando alias en español para ambas columnas--
SELECT
    CITY AS "CIUDAD",
    STATE_PROVINCE AS "PROVINCIA"
FROM LOCATIONS;


--10. Calcula el salario mensual neto aproximado si se descuenta un 20 % (salary * 0.80) para los empleados, mostrando last_name, salary y "Salario Neto"--
SELECT
    LAST_NAME,
    SALARY,
    (SALARY*0.80) AS "SALARIO NETO"
FROM EMPLOYEES;



