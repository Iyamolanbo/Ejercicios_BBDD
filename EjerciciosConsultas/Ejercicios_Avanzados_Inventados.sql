/**
NOMBRE: IYAMOLANBO
MATERIA: BASES DE DATOS
FECHA: MÁLAGA, 10/12/2026
DESCRIPCIÓN: EJERCICIOS DE CONSULTAS SELECT NIVEL AVANZADO
*/

/**1. 1. Email Corporativo Personalizado: En la tabla EMPLOYEES, muestra el apellido, el correo original (email) y una columna calculada llamada 
"Email Corporativo Completo" que genere el correo en minúsculas con la estructura "inicial_nombre.apellido@empresa.com" (por ejemplo, para Steven King 
debe ser s.king@empresa.com)*/
SELECT
    LAST_NAME,
    EMAIL,
    LOWER(SUBSTR(FIRST_NAME, 0, 1) || '.' || LAST_NAME || '@EMPRESA.COM' ) AS "EMAIL CORPORATIVO COMPLETO"
FROM EMPLOYEES;


/**2. Filtro Posicional de Caracteres: Selecciona los empleados de EMPLOYEES cuyo apellido tenga al menos 6 letras de longitud y cuya tercera letra 
sea una 'a' o una 'e'. Muestra el apellido y la longitud del apellido*/
SELECT
    LAST_NAME,
    LENGTH(LAST_NAME) AS "LONGITUD DEL APELLIDO"
FROM EMPLOYEES
WHERE (LENGTH(LAST_NAME) >= 6) AND ((SUBSTR(LAST_NAME, 3, 1) = 'a') OR (SUBSTR(LAST_NAME, 3, 1) = 'e'));


/**3. Antigüedad y Día de Fichaje: Muestra el apellido de los empleados, el día de la semana en el que fueron contratados (en texto, ej. VIERNES) y los meses 
completos que llevan en la empresa a fecha de hoy (MONTHS_BETWEEN), redondeados a 1 decimal. Filtra para mostrar únicamente a los empleados que fueron contratados
en Viernes o Sábado*/



/**4. Cierre de Trimestre: Obtener los empleados contratados en el último trimestre de cualquier año (meses de octubre, noviembre o diciembre). Muestra el employee_id,
last_name, hire_date y una columna calculada llamada "Ultimo Dia Mes Fichaje" que indique el último día del mes en el que firmaron su contrato (LAST_DAY)*/