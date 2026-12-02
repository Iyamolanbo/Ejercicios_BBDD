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


/*7. Para cada empleado, calcular el sueldo mensual total sumando el salario base y el importe correspondiente a su comisión
(si no tiene comisión, el importe a sumar debe ser 0). Mostrar en una única columna con el alias "Ingreso Mensual Completo" la estructura:
LAST_NAME, FIRST_NAME - Ingreso Total: SALARIO_TOTAL*/
SELECT
    LAST_NAME || ', ' ||
    FIRST_NAME || ' - ' ||
    CASE
        WHEN COMMISSION_PCT > 0.0 THEN (SALARY+(SALARY*COMMISSION_PCT))
        ELSE SALARY
    END AS "INGRESO MENSUAL COMPLETO"
FROM EMPLOYEES;



/*8. Mostrar el ID de empleado, apellido, salario actual y una columna llamada "Incremento Proyectado" que calcule el salario anual incrementado en un
8.5% más un bono fijo de 500 $, aplicable únicamente a aquellos empleados que no perciben comisión*/
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    SALARY,
    (SALARY*0.085)+500 AS "INCREMENTO PROYECTADO"
FROM EMPLOYEES
WHERE COMMISSION_PCT IS NULL;


/*9. Obtener el apellido, fecha de contratación y los días transcurridos desde que el empleado fue contratado hasta la fecha actual (SYSDATE),
redondeando el resultado a 0 decimales y nombrando la columna como "Dias en la Empresa"*/
SELECT
    LAST_NAME,
    HIRE_DATE,
    TRUNC((SYSDATE - HIRE_DATE),0) AS "DÍAS EN LA EMPRESA"
FROM EMPLOYEES;


/*10. Generar un informe de la tabla EMPLOYEES que calcule la retención fiscal anual estimada: un 10% del salario anual si el salario base mensual
supera los 1000$, o un 5% si es menor o igual. Mostrar el apellido, el salario base y la columna calculada como "Retencion Anual"*/
SELECT
    LAST_NAME,
    SALARY,
    CASE
        WHEN (SALARY/12) > 1000 THEN SALARY*0.10
        ELSE SALARY*0.05
    END AS "RETENCIÓN ANUAL"
FROM EMPLOYEES;


/*11. Listar el código de empleado, el puesto (job_id) y una columna calculada llamada "Importe Comision Mensual" que muestre el valor en dólares de
la comisión percibida (salary * commission_pct). Si el empleado no tiene comisión, debe mostrar el valor 0*/
SELECT
    EMPLOYEE_ID,
    JOB_ID,
    CASE
        WHEN COMMISSION_PCT > 0.0 THEN (SALARY*COMMISSION_PCT)
        ELSE 0
    END AS "IMPORTE COMISIÓN MENSUAL"
FROM EMPLOYEES;


/*12. Consultar la tabla JOB_HISTORY y calcular la duración en días de cada periodo trabajado (end_date - start_date), mostrando el employee_id, job_id
y los días transcurridos bajo el alias "Dias Servidos"*/
SELECT
    EMPLOYEE_ID,
    JOB_ID,
    (END_DATE - START_DATE) AS "DÍAS SERVIDOS"
FROM JOB_HISTORY;



