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


--11. Muestra el nombre, apellido y salario de los empleados que ganen más de 10000--
SELECT
    FIRST_NAME,
    LAST_NAME,
    SALARY
FROM EMPLOYEES
WHERE SALARY > 10000;


--12. Obtén los datos de los empleados cuyo identificador de departamento (department_id) sea 50--
SELECT *
FROM EMPLOYEES
WHERE DEPARTMENT_ID = 50;


--13. Lista los empleados cuyo puesto (job_id) sea 'IT_PROG' o 'ST_CLERK'--
SELECT *
FROM EMPLOYEES
WHERE JOB_ID = 'IT_PROG' OR JOB_ID = 'ST_CLERK';


--14. Muestra los empleados cuyo salario esté comprendido entre 4000 y 7000 (ambos inclusive) usando BETWEEN--
SELECT *
FROM EMPLOYEES
WHERE SALARY BETWEEN 4000 AND 7000;


--15. Busca todos los empleados cuyo nombre (first_name) empiece por la letra 'S'--
SELECT *
FROM EMPLOYEES
WHERE FIRST_NAME LIKE 'S%';


--16. Obtén los empleados cuyo apellido (last_name) contenga la secuencia 'man' (respetando mayúsculas/minúsculas según los datos de la tabla)--
SELECT *
FROM EMPLOYEES
WHERE LAST_NAME LIKE '%man%';


--17. Lista los empleados que no tengan comisión asignada (commission_pct a NULL)--
SELECT *
FROM EMPLOYEES
WHERE COMMISSION_PCT IS NULL;


--18. Muestra los empleados que sí tengan comisión asignada (commission_pct no nulo) y cuyo salario sea superior a 8000--
SELECT *
FROM EMPLOYEES
WHERE (COMMISSION_PCT IS NOT NULL) AND (SALARY > 8000);


--19. Recupera los empleados del departamento 80 que ganen al menos 9000, o bien los del departamento 60 que ganen más de 5000 (cuida bien el uso de paréntesis)--
SELECT *
FROM EMPLOYEES
WHERE (DEPARTMENT_ID = 80 AND SALARY < 9000) OR (DEPARTMENT_ID = 60 AND SALARY > 5000);


--20. Muestra los países (COUNTRIES) cuyo region_id esté dentro del conjunto (1, 2, 3) y cuyo nombre (region_name) no empiece por 'A'--
SELECT *
FROM REGIONS
WHERE (REGION_ID IN (1, 2, 3)) AND (REGION_NAME LIKE 'A%');


--21. Lista todos los empleados ordenados alfabéticamente por su apellido (last_name) de forma ascendente y, en caso de empate, por su nombre (first_name)--
SELECT *
FROM EMPLOYEES
ORDER BY LAST_NAME ASC, FIRST_NAME;


--22. Muestra el nombre, apellido y salario de los empleados ordenados del salario más alto al más bajo (DESC)--
SELECT
    FIRST_NAME,
    LAST_NAME,
    SALARY
FROM EMPLOYEES
ORDER BY SALARY DESC;


--23. Obtén los empleados del departamento 50 ordenados por fecha de contratación (hire_date) de la más antigua a la más reciente--
SELECT *
FROM EMPLOYEES
WHERE DEPARTMENT_ID = 50
ORDER BY HIRE_DATE ASC;


--24. Lista los empleados mostrando su last_name y commission_pct, ordenados por commission_pct de forma descendente colocando los valores nulos al final (NULLS LAST)--
SELECT
    LAST_NAME, 
    COMMISSION_PCT
FROM EMPLOYEES
ORDER BY COMMISSION_PCT DESC NULLS LAST;


--25. Calcula el salario medio, el salario máximo y el salario mínimo de toda la tabla EMPLOYEES usando funciones de agregado--
SELECT 
    ROUND(AVG(SALARY), 2) AS "SALARIO MEDIO",   --Redondea la media con 2 decimales--
    MAX(SALARY) AS "SALARIO MÁXIMO",
    MIN(SALARY) AS "SALARIO MÍNIMO"
FROM EMPLOYEES;


--26. Muestra cuántos empleados hay en total en la tabla EMPLOYEES y cuántos de ellos tienen valor en commission_pct--
SELECT 
    COUNT(COMMISSION_PCT) AS "NUM EMPLEADOS CON COMISIÓN"
FROM EMPLOYEES;


--27. Calcula el salario medio (AVG(salary)) agrupado por department_id para cada departamento de EMPLOYEES--
SELECT
    ROUND(AVG(SALARY), 2) AS "SALARIO MEDIO / DEPARTAMENTO"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID;


--28. Muestra cuántos empleados hay por cada puesto (job_id), ordenados de mayor a menor número de empleados--
SELECT
    COUNT(JOB_ID) AS "NÚMERO DE EMPLEADOS",
    JOB_ID
FROM EMPLOYEES
GROUP BY JOB_ID
ORDER BY "NÚMERO DE EMPLEADOS" DESC;


--29. Lista los department_id que tengan más de 5 empleados (GROUP BY y HAVING)--
SELECT 
    DEPARTMENT_ID,
    COUNT(DEPARTMENT_ID) AS "TRABAJADORES POR DEPARTAMENTO"
FROM EMPLOYEES
GROUP BY DEPARTMENT_ID
HAVING COUNT(DEPARTMENT_ID) > 5;


--30. Obtén los job_id cuyo salario promedio supere los 10000, mostrando el puesto y el salario promedio redondeado o directo--
SELECT
    JOB_ID,
    AVG(SALARY) AS "SALARIO PROMEDIO"
FROM EMPLOYEES
GROUP BY JOB_ID
HAVING AVG(SALARY)>10000;


