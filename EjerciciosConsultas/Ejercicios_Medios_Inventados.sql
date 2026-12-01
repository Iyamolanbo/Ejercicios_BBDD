/*1. Obtener el apellido (last_name), código de puesto (job_id), salario y fecha de contratación (hire_date) de todos los empleados 
contratados entre el 01/01/2005 y el 31/12/2007 cuyo salario sea estrictamente superior a 5000$.*/
SELECT
    LAST_NAME,
    JOB_ID,
    SALARY,
    HIRE_DATE
FROM EMPLOYEES
WHERE (HIRE_DATE BETWEEN '01/01/2005' AND '31/12/2007') AND (SALARY > 5000);


/*2. Mostrar el código de empleado (employee_id), apellido, porcentaje de comisión (commission_pct) y código de departamento (department_id) 
de aquellos empleados que reciben comisión*/
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    COMMISSION_PCT,
    DEPARTMENT_ID
FROM EMPLOYEES
WHERE (COMMISSION_PCT IS NOT NULL);


/*3. Listar el identificador, apellido y número de teléfono (phone_number) de aquellos empleados cuyo número de teléfono comience por 515 
o termine en 9, y cuyo apellido contenga la letra a (en minúscula o mayúscula)*/
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    PHONE_NUMBER
FROM EMPLOYEES
WHERE (PHONE_NUMBER LIKE '515%' OR PHONE_NUMBER LIKE '%9') AND (LAST_NAME LIKE '%a%' OR LAST_NAME LIKE '%A%');


/*4. Seleccionar el apellido, salario y puesto (job_id) de los empleados que tengan un salario fuera del rango de 4000$ a 10000$ y cuyo puesto
sea IT_PROG, SA_REP o ST_CLERK*/
SELECT
    LAST_NAME,
    SALARY,
    JOB_ID
FROM EMPLOYEES
WHERE (SALARY NOT BETWEEN '4000' AND '10000') AND (JOB_ID IN ('IT_PROG', 'SA_REP', 'ST_CLERK'));


/*5. Obtener los detalles del puesto (job_id, job_title, min_salary, max_salary) de la tabla JOBS donde la diferencia entre el salario
máximo y el salario mínimo sea superior a 7000$ y el título contenga la palabra Manager*/
SELECT
    JOB_ID,
    JOB_TITLE,
    MIN_SALARY,
    MAX_SALARY
FROM JOBS
WHERE (MAX_SALARY - MIN_SALARY > 7000) AND (JOB_TITLE LIKE '%manager' OR JOB_TITLE LIKE '%Manager' OR JOB_TITLE LIKE '%manager%' OR JOB_TITLE LIKE '%Manager%');


/*6. Consultar la tabla LOCATIONS para listar aquellas ciudades y direcciones (street_address) cuya provincia/estado (state_province) 
sea nula o cuyo código postal (postal_code) contenga un espacio en blanco*/
SELECT
    CITY,
    STREET_ADDRESS
FROM LOCATIONS
WHERE (STATE_PROVINCE IS NULL) OR (POSTAL_CODE IS NULL);

