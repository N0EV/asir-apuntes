/*
* INFO
* Empleados (#id, nombre, apellidos, oficio, fecha_alta, salario, comision, -id_departamento)
* Departamentos (#id, nombre, ubicacion)
*/

-- ? a) Nombre y apellidos de los empleados cuyo nombre empieza por 'A', ordenado por apellido
SELECT nombre, apellidos
FROM empleados
WHERE nombre LIKE 'A%'
ORDER BY apellidos;

-- ? b) Nombre, apellidos y departamento de los empleados que trabajan como 'Analista'
SELECT e.nombre, e.apellidos, d.nombre
FROM empelados e
INNER JOIN departamentos d 
    ON d.id = e.id_departamento
WHERE d.nombre = 'Analista';

-- ? c) Mostrar el salario medio de los empleados que trabajan como 'Programador'
SELECT AVG(salario) AS salario_medio
FROM empleados
WHERE oficio = 'Programador';

-- ? d) Nombre y apellidos de los empleados que no han conseguido ninguna comisión, ordenado por apellido
SELECT nombre, apellidos
FROM empleados
WHERE comision IS NULL
ORDER BY apellidos;

-- ? e) Nombre, apellidos y oficio de los empleados que ganan menos de 1000 euros
SELECT nombre, apellidos, oficio
FROM empleados
WHERE salario < 1000;

-- ? f) Oficio y fecha de alta de los empleados que trabajan en el departamento de 'Ventas', ordenado por fecha de alta
SELECT e.oficio, e.fecha_alta
FROM empleados e
INNER JOIN departamentos d
    ON d.id = e.id_departamento
WHERE d.nombre = 'Ventas'
ORDER BY e.fecha_alta;
-- CON SUBCONSULTA
SELECT oficio, fecha_alta
FROM empleados
WHERE id_departamento = (
    SELECT id
    FROM departamentos
    WHERE nombre = 'Ventas')
ORDER BY fecha_alta;

-- ? g) Nombre, apellidos y antigüedad de todos los empleados
SELECT nombre, apellidos, DATEDIFF(year, CURDATE(), fecha_alta) AS antigüedad_años
FROM empleados;

-- ? h) ¿Cuántos empleados se han contratado este año?
SELECT COUNT(*) AS nuevos_empleados
FROM empleados
WHERE YEAR(fecha_alta) = YEAR(CURDATE());