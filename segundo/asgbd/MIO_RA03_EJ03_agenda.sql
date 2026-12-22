CREATE DATABASE IF NOT EXISTS agenda;
USE agenda;
DROP DATABASE agenda;
CREATE TABLE contactos(
    id_persona TINYINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(15),
    apellidos VARCHAR(16),
    direccion VARCHAR(11),
    ciudad VARCHAR(9),
    edad TINYINT UNSIGNED,
    hijos TINYINT UNSIGNED DEFAULT 0,
    sueldo SMALLINT UNSIGNED,
    -- CHECK (id_persona <= 99), Con auto_increment se suele limitar en front pero aqui es como medio se podria
    CHECK (edad <= 99),
    CHECK (hijos <= 9),
    CHECK (sueldo <= 9999)
);

SELECT * FROM contactos;
INSERT INTO contactos VALUES
(1, 'MARCO ANTONIO', 'TREJO LEMUS', 'CALLE E 822', 'MADRID', 40, 2, 1500),
(2, 'MARTA', 'TREJO LEMUS', 'CALLE E 823', 'MADRID', 38, 0, 1500),
(3, 'JUANA ELVIRA', 'TREJO LEMUS', 'CALLE E 824', 'MADRID', 33, 1, 1500),
(4, 'NORA', 'TREJO LEMUS', 'CALLE E 825', 'MADRID', 37, 1, 1500),
(5, 'MARCELO', 'SOBREVILLA TREJO', 'CALLE E 826', 'BARCELONA', 25, 0, 1500),
(6, 'LAURA', 'TREJO CAMPOS', 'CALLE E 827', 'BARCELONA', 38, 2, 1500),
(7, 'MARIA DE LA LUZ', 'TREJO BAUTISTA', 'CALLE E 828', 'SEVILLA', 40, 3, 1500),
(8, 'TRINIDAD', 'SOBREVILLA TREJO', 'CALLE E 829', 'VALENCIA', 22, 1, 1500),
(9, 'JOSE', 'SOBREVILLA TREJO', 'CALLE E 830', 'VALENCIA', 26, 2, 1500),
(10, 'SAMUEL', 'OLMEDA TREJO', 'CALLE E 831', 'VALENCIA', 28, 0, 1500),
(11, 'PEPE', 'GARCIA LOPEZ', 'CALLE E 900', 'LEÓN', 31, 1, 1500);

/* Funcion para un insert poner LAST_INSERT_ID()*/
INSERT INTO contactos VALUES (last_insert_id(), 'dato', 'dato', 'dato', 'ciudad', '12', '1', '1');
-- 1) Haz un listado de todos sus datos.
SELECT * FROM contactos;
-- 2) listado de nombre y apellidos.
SELECT nombre, apellidos FROM contactos;
-- 3)
SELECT DISTINCT ciudades FROM contactos;
-- 4)
SELECT nombre FROM contactos WHERE nombre = 'pepe';
-- 5)
SELECT * FROM contactos WHERE id_persona = 3;
-- 6)
SELECT * FROM contactos WHERE nombre = 'Marcelo' AND apellidos = 'Sobrevilla Trejo';
-- 7)
SELECT * FROM contactos WHERE nombre = 'Marta' OR nombre = 'Trinidad';
-- 8)
SELECT * FROM contactos WHERE apellidos = 'Sobrevilla Trejo' AND nombre = 'Marcelo' OR nombre = 'Jose';
/* Tambien se podria con el in: AND nombre IN ('Marcelo0, 'Jose'); */
-- 9) Ahora vamos a seleccionar todas las personas de la tabla, pero mostrando en orden por el campo Nombre
SELECT nombre FROM contactos ORDER BY nombre;
-- 10) Ahora vamos a seleccionar a todas las personas de la tabla pero mostrándolas en un orden descendente por el campo Nombre.
SELECT nombre FROM contactos ORDER BY nombre DESC;
-- 11) Insertaremos un nuevo registro:
INSERT INTO contactos VALUES (LAST_INSERT_ID(), 'JESUS', 'AVG HACE', 'CALLE E998', 'SALAMANCA', 30, 8, 2000);
-- 12) Todos los datos de los nombres de personas que empiecen por “m” en orden ascendente.
SELECT nombre FROM contactos WHERE nombre LIKE 'M%' ORDER BY nombre;
-- 13) Todas las personas cuyos apellidos terminen en “s”
SELECT apellidos, nombre FROM contactos WHERE apellidos LIKE '%S';
-- 14) Todas las personas que no sean de “Leon”
SELECT * FROM contactos WHERE ciudad NOT LIKE 'Le_n';
-- 15) Todas las personas que se llamen Jose y que no sean de Barcelona
SELECT nombre, apellidos FROM contactos WHERE nombre = 'Jose' AND ciudad <> 'Barcelona';
-- 16) Mostar todas las personas que son mayor de edad.
SELECT * FROM contactos WHERE edad >= 18;
-- 17) ¿Cuántas personas hay?
SELECT COUNT(*) AS Num_Personas FROM contactos;
-- 18) ¿Cuántas personas hay menores de edad?
SELECT COUNT(*) AS Personas_menores FROM contactos WHERE edad < 18;
-- 19) Incrementar el sueldo de aquellas personas que tengan dos o más hijos
SELECT * FROM contactos WHERE hijos >= 2;
SET SQL_SAFE_UPDATES = 0;
UPDATE contactos SET sueldo = sueldo * 1.05 WHERE hijos >= 2;
SET SQL_SAFE_UPDATES = 1;
-- 20) ¿Cuántas personas no tienen hijos?
SELECT COUNT(*) AS PersonasSinHijos FROM contactos WHERE hijos = 0;
-- 21) Mostrar el nombre de las personas que tienen hijos y además son de Madrid
SELECT nombre FROM contactos WHERE hijos > 0 AND ciudad = 'Madrid';
-- 22) El sueldo mayor
SELECT nombre, MAX(sueldo) AS cantidad FROM contactos;
-- 23) La suma de todos los sueldos
SELECT SUM(sueldo) AS Sueldo FROM contactos;
-- 24) La media de edad
SELECT ROUND(AVG(edad),0) AS MediaEdad FROM contactos;
-- 25) la mínima edad
SELECT nombre, MIN(edad) FROM contactos;
-- 26) Todos los nombres de personas sin repetición
SELECT DISTINCT nombre FROM contactos;
-- 27) Insertar una nueva fila, pero solo agregaran datos en las columnas P_id, Nombre y Apellidos
SELECT * FROM contactos;
-- INSERT INTO contactos (id_persona, nombre, apellidos) VALUES (LAST_INSERT_ID(), 'LUIS', 'GARCIA'); /* Esto para cuando no hay AUTO_INCREMENT*/
INSERT INTO contactos (nombre, apellidos) VALUES ('LUIS', 'GARCIA');
-- 28) Ahora vamos a actualizar la persona "Laura Trejo Campos" en la tabla Contactos con su nueva dirección y Ciudad.
SET SQL_SAFE_UPDATES =0;
UPDATE contactos SET direccion = 'CALLE A 288', ciudad = 'ZAMORA' WHERE nombre = 'LAURA' AND apellidos ='TREJO CAMPOS';
SET SQL_SAFE_UPDATES =1;
-- 29) Ahora vamos a borrar la persona "Marco Antonio Trejo Lemus" en la tabla Contactos.
SET SQL_SAFE_UPDATES =0;
DELETE FROM contactos WHERE nombre = 'MARCO' AND apellidos = 'TREJO LEMUS';
SET SQL_SAFE_UPDATES =1;
-- 30) Borramos todas las filas de la tabla.
SET SQL_SAFE_UPDATES =0;
DELETE FROM contactos;
SET SQL_SAFE_UPDATES =1;