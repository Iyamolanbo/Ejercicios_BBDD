--1. Debido a problemas presupuestarios, el departamento de recursos humanos necesita un informe que muestre el apellido y el salario de los empleados que ganan más de 12000--
SELECT
    LAST_NAME,
    SALARY
FROM EMPLOYEES
WHERE SALARY > 12000;


--2. Cree un informe que muestre el apellido y el número de departamento para el número de empleado 176--
SELECT
    LAST_NAME,
    DEPARTMENT_ID
FROM EMPLOYEES
WHERE EMPLOYEE_ID LIKE 176;


--3.Listar el apellido y el salario de todos los empleados cuyo salario no esté en el rango de 5000 a 12000--