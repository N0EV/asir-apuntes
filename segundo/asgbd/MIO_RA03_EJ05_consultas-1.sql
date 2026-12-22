USE reservas;
SHOW TABLES;
-- TODO: 1- Mostrar nombre y fecha nacimiento de los usuarios de Ponferrada
SELECT nombre, fecha_nacimiento
FROM usuarios
WHERE ciudad = 'Ponferrada';
-- TODO: 2- Mostrar todos los campos de los usuarios que han nacido antes del año 2000
SELECT * 
FROM usuarios 
WHERE fecha_nacimiento < '2000-01-01';

SELECT * 
FROM usuarios 
WHERE YEAR(fecha_nacimiento) < 2000;
-- TODO: 3- Mostrar el precio y el id de pista de las reservas que se han realizado en el año 2021
SELECT id_pista, precio, fecha_reserva 
FROM reservas 
WHERE fecha_reserva >= '2021-01-01'
	AND fecha_reserva <= '2021-12-31';
    
SELECT id_pista, precio, fecha_reserva
FROM reservas
WHERE YEAR(fecha_reserva) = 2021;
-- TODO: 4- Mostrar los codigos y los tipos de las pistas de tenis o de futbol
SELECT codigo, tipo
FROM pistas
WHERE tipo = 'tenis'
	OR tipo = 'futbol';
-- Tambien se puede con where tipo IN ('tenis','futbol');
-- 5- Mostrar el email y el dni de los usuarios que son de León y han  nacido antes de 1995.
SELECT email, dni
FROM usuarios
WHERE ciudad = 'León'
	AND YEAR(fecha_nacimiento) < 1995;
-- 6- Mostrar todos los campos de los polideportivos de 'Bembire' cuya extensión es mayor a 250.
SELECT *
FROM polideportivos
WHERE ciudad = 'Bembibre' 
	AND extension > 250;
-- 7- Mostrar el id de las reservas que se han jugado en enero de 2022 y son más caras de 6 €.
SELECT id
FROM reservas
WHERE precio > 6 
	AND YEAR(fecha_uso) = 2022 
    AND MONTH(fecha_uso) = 1;
-- 8- Mostrar nombre y apellidos de los nacidos en 1985
SELECT nombre, apellidos
FROM usuarios
WHERE YEAR(fecha_nacimiento) = 1985;
-- 9- Mostrar los distintos tipos de pistas que haya
SELECT DISTINCT tipo FROM pistas;
-- 10- Mostrar las distintas ciudades de procedencia de los usuarios menos a 20 años.
SELECT DISTINCT ciudad 
FROM usuarios 
WHERE fecha_nacimiento > DATE_SUB(CURDATE(), INTERVAL 20 YEAR);

-- 11- Incrementar el descuento de los usuarios de Ponferrada y de Bembire un 10%
SELECT * FROM usuarios;
SET SQL_SAFE_UPDATES = 0;
UPDATE usuarios SET descuento = descuento * 1.1 WHERE ciudad IN ('Ponferrada', 'Bembire');
SET SQL_SAFE_UPDATES = 1;
-- 12- Mostrar el codigo de las pistas de baloncesto que cuesten entre 5 y 7 €.
SELECT codigo FROM pistas WHERE tipo = 'baloncesto' AND precio BETWEEN 5 AND 7;

-- 13- Reducir un 50% el precio de las pistas de baloncesto que cuesten entre 5 y 7 €.
SET SQL_SAFE_UPDATES = 0;
UPDATE pistas SET precio = precio * 0.5 WHERE tipo = 'baloncesto' AND precio BETWEEN 5 AND 7;
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM pistas;
-- 14- Mostrar el precio más caro de una pista.
SELECT MAX(precio) AS precio_maximo FROM pistas;

-- 15- Mostrar la media de precios de las reservas.
SELECT AVG(precio) AS media_precio FROM reservas;

-- 16- Mostrar la fecha de nacimiento del usuario más joven.
-- Nota: El más joven es el que tiene la fecha de nacimiento Mayor (más cercana a hoy)
SELECT MAX(fecha_nacimiento) AS mas_joven FROM usuarios;

-- 17- Mostrar la fecha de proxima revisión más antigua de las pistas abiertas
-- Nota: Tu tabla se llama 'pistas_abiertas' y el campo es 'proxima_revision'
SELECT MIN(proxima_revision) AS revision_mas_antigua FROM pistas_abiertas;
