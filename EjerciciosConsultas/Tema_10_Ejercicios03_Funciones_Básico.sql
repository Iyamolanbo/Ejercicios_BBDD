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


/**6. El departamento de Recursos Humanos desea encontrar la duración del empleo para cada empleado. Para cada empleado, muestre el apellido
y calcule el número de meses entre el día de hoy y la fecha en que se contrató al empleado. Etiquete la columna Meses Trabajados. Ordena tus
resultados por el número de meses empleados. Redondee el número de meses hasta el número entero más cercano. Nota: Sus resultados serán diferentes*/
SELECT
    LAST_NAME,
    CEIL(MONTHS_BETWEEN(SYSDATE, HIRE_DATE)) AS "MESES TRABAJADOS"
FROM EMPLOYEES
ORDER BY CEIL(MONTHS_BETWEEN(SYSDATE, HIRE_DATE)) DESC;


/**7. Escriba la consulta que debe mostrar el apellido con la primera letra en mayúsuculas y en otra columna la longitud de dicho apellido. Se 
soicitará al usuario por pantalla la primera letra por la que comienza el apellido. Por ejemplo, si el usuario ingresa H (en mayúscula) cuando 
se le solicita una letra, la salida debe mostrar (filtrar) a todos los empleados cuyo apellido comienza con la letra "M"*/
SELECT
    INITCAP(LAST_NAME) AS "APELLIDO",
    LENGTH(LAST_NAME) AS "LONGITUD DEL APELLIDO"
FROM EMPLOYEES
WHERE LAST_NAME LIKE UPPER('&APELLIDO%');


/**8. Cree una consulta para mostrar el apellido y el salario de todos los empleados. Formatee el salario con 15 caracteres de longitud, 
con el símbolo € a la izquierda. Etiqueta la columna SALARIO*/
SELECT
    LAST_NAME,
    LPAD(SALARY, '15', '€') AS "SALARIO"
FROM EMPLOYEES;
    

/**9. Cree una consulta que muestre los primeros tres caracteres de los apellidos de los empleados e indique los montos de sus salarios con asteriscos.
Cada asterisco significa mil dólares. Ordene los datos en orden descendente de salario. Etiquete la columna EMPLEADOS_Y_SALARIOS*/
SELECT
    SUBSTR(LAST_NAME, 1, 3) || '_' ||
    RPAD('*', TRUNC(SALARY/1000), '*') AS "EMPLEADOS_Y_SALARIOS"
FROM EMPLOYEES
ORDER BY SALARY DESC;


/**10. Cree una consulta para mostrar el apellido y el número de semanas trabajadas para todos los empleados en el departamento 90. Etiquete el número
de semanas de la columna como TRABAJADAS. Truncar el valor de la cantidad de semanas a 0 decimales. Muestre los registros en orden descendente del número
de semanas trabajadas del empleado*/
SELECT
    LAST_NAME,
    (TRUNC(MONTHS_BETWEEN(SYSDATE, HIRE_DATE))*4) AS "TRABAJADAS"
FROM EMPLOYEES
WHERE DEPARTMENT_ID = 90
ORDER BY (TRUNC(MONTHS_BETWEEN(SYSDATE, HIRE_DATE))*4) DESC;
    
    
