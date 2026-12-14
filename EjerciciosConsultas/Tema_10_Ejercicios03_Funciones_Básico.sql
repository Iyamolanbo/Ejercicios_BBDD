--1. Escribe una consulta para mostrar la fecha actual. Etiqueta la columna Fecha--
SELECT SYSDATE AS "FECHA"
FROM DUAL;


/**2. El departamento de recursos humanos necesita un informe para mostrar el número de empleado, el apellido, el salario y
el salario aumentados en un 10.5% (expresado como un número entero) para cada empleado. Etiquetar la columna Nuevo salario*/
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    SALARY,
    TRUNC(SALARY*1.05) AS "NUEVO SALARIO"
FROM EMPLOYEES;


--3. Ejecuta la consulta anterior, pero con un incremento de salario del 16%--
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    SALARY,
    TRUNC(SALARY*1.6) AS "NUEVO SALARIO"
FROM EMPLOYEES;


--4. Modifique la consulta anterior para agregar una columna que resta el salario antiguo del nuevo salario. Nombrar la columna como Incremento--
SELECT
    EMPLOYEE_ID,
    LAST_NAME,
    SALARY,
    TRUNC(SALARY*1.6) AS "NUEVO SALARIO",
    TRUNC(SALARY*1.6) - SALARY AS "INCREMENTO"
FROM EMPLOYEES;


/**5. Escribe una consulta que muestre el apellido (con la primera letra en mayúscula y todas las demás letras en minúscula) y 
la longitud del apellido de todos los empleados cuyo nombre comience con las letras J, A o M. Dé a cada columna una etiqueta apropiada.
Ordene los resultados por los apellidos de los empleados.*/
SELECT
    FIRST_NAME,
    INITCAP(LAST_NAME),
    LENGTH(LAST_NAME) AS "LONGITUD APELLIDO"
FROM EMPLOYEES
WHERE FIRST_NAME LIKE 'J%' OR FIRST_NAME LIKE 'A%' OR FIRST_NAME LIKE 'M%'
ORDER BY LAST_NAME ASC;


