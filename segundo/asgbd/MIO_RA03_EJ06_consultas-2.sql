-- Usamos y mostramos las tablas
USE reservas;
SHOW tables;

-- 1. Cantidad de usuarios nacidos en el año 2000
SELECT COUNT(*) AS cantidad_usuarios 
FROM usuarios
WHERE YEAR(fecha_nacimiento) = 2000;

SELECT * from usuarios WHERE YEAR(fecha_nacimiento) = 2000;

-- 2. Cantidad de pistas de cada tipo. Mostrar cantidad y tipo
SELECT COUNT(id) AS cantidad_pistas, tipo
FROM pistas
GROUP BY tipo
ORDER BY cantidad_pistas DESC;

-- 3. Suma de los precios de las pistas de tipo tenis
SELECT CONCAT(ROUND(SUM(precio),2), ' €') AS cantidad_total
FROM pistas
WHERE tipo = 'tenis';

-- 4. Promedio de extensión de los polideportivos por cada ciudad. Mostrar promedio y ciudad
SELECT AVG(extension) AS promedio_extension, ciudad
FROM polideportivos
GROUP BY ciudad
ORDER BY promedio_extension DESC;

-- 5. Cantidad de usuarios nacidos por cada año
SELECT COUNT(*) AS usuarios, YEAR(fecha_nacimiento) AS anio
FROM usuarios
GROUP BY anio
ORDER BY anio;

-- 6. Dinero total ganado en reservas por cada año
SELECT YEAR(fecha_reserva) AS anio, CONCAT(ROUND(SUM(precio), 2), ' €') AS total_ganado
FROM reservas
GROUP BY YEAR(fecha_reserva)
ORDER BY anio ASC;

-- 7. Cuantas reservas se han hecho en el año actual
SELECT COUNT(fecha_reserva) AS cantidad_reservas
FROM reservas
WHERE YEAR(fecha_reserva) = YEAR(CURDATE());

-- 8. Fecha de nacimiento del usuario de Ponferrada más joven
SELECT fecha_nacimiento, nombre
FROM usuarios
WHERE ciudad = 'Ponferrada'
ORDER BY fecha_nacimiento DESC
LIMIT 1;
-- Mejor suloción supuestamente
SELECT MAX(fecha_nacimiento) AS fecha
FROM usuarios
WHERE ciudad = 'Ponferrada';

-- 9. Cuantas reservas se jugaron el año pasado
SELECT COUNT(id) AS cantidad_reservas
FROM reservas
WHERE YEAR(fecha_uso) = YEAR(CURDATE()) -1;

-- 10. Cantidad de dinero recaudada por cada mes de los meses de verano del año pasado
SELECT MONTHNAME(fecha_reserva) AS mes, CONCAT(ROUND(SUM(precio), 2), ' €') AS dinero_recaudado
FROM reservas
WHERE YEAR(fecha_reserva) = YEAR(CURDATE()) - 6 -- Porque del año pasado no tenemos nada
  AND MONTH(fecha_reserva) IN (6, 7, 8)
GROUP BY MONTH(fecha_reserva)
ORDER BY mes DESC;

-- 11. Cantidad de nacidos por cada mes (Con nombres de mes)
SELECT MONTHNAME(fecha_nacimiento) AS mes, COUNT(dni) AS cantidad_nacidos
FROM usuarios
GROUP BY MONTHNAME(fecha_nacimiento), MONTH(fecha_nacimiento)
ORDER BY MONTH(fecha_nacimiento) ASC;

SELECT COUNT(*) AS 'CANTIDAD', MONTHNAME(fecha_nacimiento) AS 'mes'
FROM usuarios
GROUP BY MONTH(fecha_nacimiento)
ORDER BY MONTH(fecha_nacimiento);

-- 12. Cantidad de reservas realizadas por cada día  de la semana
SELECT DAYNAME(fecha_uso) AS dia_semana, COUNT(id) AS cantidad_reservas
FROM reservas
GROUP BY DAYNAME(fecha_uso), WEEKDAY(fecha_uso)
ORDER BY WEEKDAY(fecha_uso) ASC;

-- 13. Nombre y dni del usuario más joven
SELECT nombre, dni, fecha_nacimiento
FROM usuarios
ORDER BY fecha_nacimiento DESC
LIMIT 1;

-- 14 Código de la pista de baloncesto más cara
SELECT codigo, tipo
FROM pistas
WHERE tipo = 'baloncesto'
ORDER BY precio DESC
LIMIT 1;

-- otra forma de hacerlo
SELECT codigo, tipo
FROM pistas
WHERE tipo = 'baloncesto'
	AND precio = (
		SELECT MAX(precio)
        FROM pistas
        WHERE tipo = 'baloncesto');
        
-- 15. Nombre y dirección de los polideportivos cuya extensión está por encima de la media
SELECT nombre, direccion
FROM polideportivos
WHERE extension > (
    SELECT AVG(extension)
    FROM polideportivos
);

-- 16. Cantidad de pistas que no tienen asignado un precio
SELECT COUNT(id)
FROM pistas
WHERE precio IS NULL;

-- 17. Cantidad de pistas de cada tipo que no tienen asignado un precio
SELECT COUNT(id), tipo
FROM pistas
WHERE precio IS NULL
GROUP BY tipo;

-- 18. Cantidad de usuarios que tienen asignado un descuento.
SELECT COUNT(id) AS cantidad_usuarios
FROM usuarios
WHERE descuento IS NOT NULL;

-- 19. Cantidad de usuarios de Burgos que no tienen asignado descuento
SELECT COUNT(id)
FROM usuarios
WHERE ciudad = 'Burgos'
    AND descuento IS NULL;