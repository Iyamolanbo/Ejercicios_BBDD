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


/*13. Listar el apellido, el código de departamento y el porcentaje de comisión (commission_pct) de todos los empleados del departamento 80, ordenados
en primer lugar por comisión de forma descendente colocando los valores nulos al principio (NULLS FIRST), y en segundo lugar por apellido alfabéticamente*/
SELECT
    LAST_NAME,
    EMPLOYEE_ID,
    COMMISSION_PCT
FROM EMPLOYEES
WHERE DEPARTMENT_ID = 80
ORDER BY COMMISSION_PCT ASC NULLS FIRST, LAST_NAME ASC;


/*14. Obtener el ID de empleado, salario mensual y salario anual total considerando comisiones (SALARY * 12) + (SALARY * 12 * NVL(COMMISSION_PCT,0)), 
ordenando los resultados de forma descendente por la tercera columna utilizando su posición en el SELECT*/
SELECT
    EMPLOYEE_ID,
    ROUND((SALARY/12), 2) AS "SALARIO MENSUAL",
    (SALARY * 12) + (SALARY * 12 * NVL(COMMISSION_PCT,0)) AS "SALARIO ANUAL COMISIONADO"
FROM EMPLOYEES
ORDER BY "SALARIO ANUAL COMISIONADO" DESC;


/*15. Seleccionar el título del puesto (job_title) y el salario medio teórico (min_salary + max_salary) / 2 de la tabla JOBS, ordenando la salida por 
dicho salario medio en orden descendente*/
SELECT
    JOB_TITLE,
    (MIN_SALARY + MAX_SALARY)/2 AS "SALARIO MEDIO TEÓRICO"
FROM JOBS
ORDER BY "SALARIO MEDIO TEÓRICO" DESC;


/*16.  Mostrar los empleados cuyo identificador de mánager (manager_id) no sea nulo, ordenados en orden ascendente por department_id y, para departamentos
iguales, en orden descendente por fecha de contratación (hire_date)*/
SELECT 
    EMPLOYEE_ID,
    LAST_NAME,
    DEPARTMENT_ID,
    HIRE_DATE,
    MANAGER_ID
FROM EMPLOYEES
WHERE MANAGER_ID IS NOT NULL
ORDER BY DEPARTMENT_ID ASC, HIRE_DATE DESC;


/*17. Obtener de la tabla COUNTRIES el ID del país, el nombre del país y el ID de región, ordenados por region_id en orden descendente y luego por country_name
en orden ascendente*/
SELECT
    COUNTRY_ID,
    COUNTRY_NAME,
    REGION_ID
FROM COUNTRIES
ORDER BY REGION_ID DESC, COUNTRY_NAME ASC;


/*18. Listar el apellido, el salario y la comisión de todos los empleados, forzando a que los empleados que perciben comisión aparezcan primero ordenados de mayor 
a menor comisión, y los que no tienen comisión aparezcan al final (NULLS LAST)*/
SELECT
    LAST_NAME,
    SALARY,
    COMMISSION_PCT
FROM EMPLOYEES
ORDER BY COMMISSION_PCT DESC NULLS LAST;


--19. Calcular el salario total anual invertido por la empresa en el departamento 80, el salario promedio redondeado a 2 decimales, el salario máximo y el salario mínimo--
SELECT 
    SUM(SALARY) AS "SALARIO TOTAL ANUAL",
    ROUND(AVG(SALARY), 2) AS "SALARIO PROMEDIO",
    MAX(SALARY) AS "SALARIO MÁXIMO",
    MIN(SALARY) AS "SALARIO MÍNIMO"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING DEPARTMENT_ID = 80;


--20. Determinar el número total de empleados que reciben comisión y el importe total pagado en comisiones mensuales (salary * commission_pct) en toda la empresa--
SELECT
    COUNT(*) AS "NÚMERO TOTAL DE EMPLEADOS",
    SUM(SALARY*COMMISSION_PCT) AS "IMPORTE TOTAL COMISIONES"
FROM EMPLOYEES
WHERE COMMISSION_PCT IS NOT NULL;


--21. Hallar la fecha de contratación más antigua (MIN) y la más reciente (MAX) de la plantilla, nombrando las columnas como "Primer Fichaje" y "Ultimo Fichaje"--
SELECT
    MIN(HIRE_DATE) AS "PRIMER FICHAJE",
    MAX(HIRE_DATE) AS "ÚLTIMO FICHAJE"
FROM EMPLOYEES;


--22. Contar cuántos empleados pertenecen a los departamentos 50 u 80 y tienen un salario superior a 5000$--
SELECT
    COUNT(*) AS "NÚMERO DE EMPLEADOS"
FROM EMPLOYEES
WHERE DEPARTMENT_ID IN (50, 80) AND SALARY > 5000;


--23. Calcular el salario promedio de los empleados que fueron contratados a partir del 01/01/2006--
SELECT
    ROUND(AVG(SALARY), 2) AS "SALARIO PROMEDIO"
FROM EMPLOYEES
WHERE HIRE_DATE >= '01-01-2006';


--24. En la tabla LOCATIONS, contar cuántas ciudades diferentes existen registradas por cada país, excluyendo aquellas ubicaciones que no tengan código postal--
SELECT
    COUNT(DISTINCT CITY) AS "CIUDADES POR PAÍSES",
    COUNTRY_ID
FROM LOCATIONS
WHERE POSTAL_CODE IS NOT NULL
GROUP BY COUNTRY_ID;


--25. Obtener el ID de departamento, el salario promedio (redondeado a 2 decimales) y el número de empleados para cada departamento que tenga más de 5 empleados--
SELECT
    DEPARTMENT_ID,
    ROUND(AVG(SALARY), 2) AS "SALARIO PROMEDIO",
    COUNT(EMPLOYEE_ID) AS "EMPLEADOS POR DEPARTAMENTO"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING COUNT(EMPLOYEE_ID) > 5;


/*26. Listar los códigos de puesto (job_id) junto con la suma total de salarios de cada puesto, omitiendo el puesto 'AD_PRES' y mostrando solo aquellos 
puestos cuya suma salarial sea superior a 20000$*/
SELECT
    JOB_ID,
    SUM(SALARY) AS "SUMA SALARIO POR PUESTO"
FROM EMPLOYEES
GROUP BY JOB_ID
HAVING SUM(SALARY) > 20000 AND JOB_ID NOT LIKE 'AD_PRES';


/*27. Para cada mánager (manager_id), calcular el número de empleados a su cargo y el salario mínimo de sus subordinados. Excluir los empleados que no tienen 
mánager y mostrar solo aquellos mánagers que tengan a su cargo 3 o más empleados*/
SELECT 
    MANAGER_ID,
    COUNT(MANAGER_ID) AS "EMPLEADOS A SU CARGO",
    MIN(SALARY) AS "SALARIO MÍNIMO EMPLEADOS"
FROM EMPLOYEES
WHERE MANAGER_ID IS NOT NULL
GROUP BY MANAGER_ID
HAVING COUNT(MANAGER_ID) >= 3;


/*28. Obtener el salario máximo de cada departamento, mostrando el department_id y dicho salario máximo, únicamente para aquellos departamentos cuyo salario 
máximo sea superior a 10000$, ordenando el resultado de mayor a menor salario*/
SELECT
    DEPARTMENT_ID,
    MAX(SALARY) AS "SALARIO MÁXIMO"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING MAX(SALARY) > 10000
ORDER BY MAX(SALARY) DESC;


/*29. Agrupar por departamento y puesto (department_id, job_id) mostrando el recuento de empleados y el salario promedio, filtrando únicamente aquellos grupos
donde el salario promedio esté entre 3000$ y 9000$*/
SELECT
    DEPARTMENT_ID,
    JOB_ID,
    COUNT(DEPARTMENT_ID) AS "EMPLEADOS",
    ROUND(AVG(SALARY), 2) AS "SALARIO PROMEDIO"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID, JOB_ID
HAVING ROUND(AVG(SALARY), 2) BETWEEN 3000 AND 9000;


/*30. Listar los departamentos (department_id) en los que la diferencia entre el salario máximo y el salario mínimo de sus empleados sea mayor a 4000$, 
mostrando el department_id, el salario máximo, el salario mínimo y la diferencia calculada*/
SELECT
    DEPARTMENT_ID,
    MAX(SALARY) AS "SALARIO MÁXIMO",
    MIN(SALARY) AS "SALARIO MÍNIMO",
    (MAX(SALARY) - MIN(SALARY)) AS "DIFERENCIA MAX-MIN"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING (MAX(SALARY) - MIN(SALARY)) > 4000;

