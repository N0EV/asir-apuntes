/*
    ┌──────────────────────────────────────────────┐
    │     EL REGISTRO DE EMPLEADOS Y PÓLIZAS       │
    └──────────────────────────────────────────────┘

    Esquema:

    Empleados      (#id, dni, nombre, salario)
    Vendedores     (#id, nro_vendedor, zona, -id_empleado)
    Polizas        (#id, nro_poliza, importe, beneficiario,
                    -id_vendedor, fecha, fecha_vencimiento)
    Empleado_Jefe  (#-id_empleado, -id_jefe)

*/

-- 1. Nombre de los vendedores de la zona Norte
SELECT e.nombre
FROM empleados e
INNER JOIN vendedores v
    ON v.id_empleado = e.id
WHERE v.zona = 'Norte';

-- 2. Nombre del jefe del vendedor con número de vendedor 123456
SELECT e.nombre AS Nombre
FROM empleados e
INNER JOIN vendedores v
    ON v.id_empleado = e.id
INNER JOIN empleado_jefe ef
    ON ef.id_empleado = e.id
INNER JOIN empleado_jefe j
    ON j.id_jefe = e.id
WHERE nro_vendedor = '123456';

-- CON SUBCONSULTA
SELECT nombre
FROM empleados
WHERE id IN (
    SELECT id_jefe
    FROM empleado_jefe
    WHERE id_empleado = (
        SELECT id_empleado
        FROM Vendedores
        WHERE nro_empleado = 123456
    )
);

-- 3. ¿Cuántos vendedores hay en la zona Norte?
SELECT COUNT(*) AS Total_vendedores
FROM vendedores v
WHERE zona = 'Norte';

-- 4. Número de vendedores cuyo nombre empieza por 'A'
SELECT COUNT(*) AS Numero_vendedores
FROM vendedores v
INNER JOIN empleados e
    ON e.id = v.id_empleado
WHERE e.nombre LIKE 'A%';

-- 5. ¿Cuántos vendedores tienen jefe?
SELECT COUNT(*) AS Cantidad_vendedores
FROM vendedores v
INNER JOIN empleado_jefe ef
    ON ef.id_empleado = v.id_empleado;

-- 6. ¿Cuántos vendedores no tienen jefe?
SELECT COUNT(*) AS Cantidad_vendedores
FROM vendedores v
LEFT JOIN empleado_jefe ef
    ON ef.id_empleado = v.id_empleado
WHERE ef.id_empleado IS NULL;

-- 7. Nombre de los empleados cuyo jefe es José Pérez
SELECT e.nombre AS Nombre
FROM empleados e
INNER JOIN empleado_jefe ef
    ON ef.id_empleado = e.id
INNER JOIN empleados j
    ON j.id = ef.id_jefe
WHERE j.nombre = 'José Pérez';

-- 8. Importe total de las pólizas vendidas por vendedores de la zona Norte
SELECT CONCAT(ROUND(SUM(p.importe),2), ' ', '€') AS total
FROM polizas p
INNER JOIN vendedores v
    ON v.id = p.id_vendedor
WHERE v.zona = 'Norte';

-- 9. Número de póliza e importe de las pólizas vendidas por vendedores
--    cuyo jefe es Pablo Collado
SELECT 
    p.nro_poliza AS 'Número de póliza',
    CONCAT(ROUND(p.importe, 2), ' ', '€') AS Importe
FROM polizas p
INNER JOIN vendedores v
    ON v.id = p.id_vendedor
INNER JOIN empleados e
    ON e.id = v.id_empleado
INNER JOIN empleado_jefe ef
    ON ef.id_empleado = e.id
INNER JOIN empleados j
    ON j.id = ef.id_jefe 
WHERE j.nombre = 'Pablo Collado';

-- 10. ¿Cuántas pólizas se vendieron cada mes del año pasado?
SELECT 
	COUNT(*) AS 'Pólizas Vendidas en 2025',
    MONTHNAME(p.fecha) AS Mes 
FROM polizas p
WHERE YEAR(p.fecha) = 2025
GROUP BY MONTH(p.fecha), MONTHNAME(p.fecha);

-- 11. Número e importe de las pólizas que vencen mañana
SELECT
    p.nro_poliza AS 'Número',
    CONCAT(ROUND(p.importe, 2), ' ', '€') AS Importe
FROM polizas p
WHERE p.fecha_vencimiento = DATE_ADD(CURDATE(), INTERVAL 1 DAY);