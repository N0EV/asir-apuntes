/* 
* NOTA: los caracteres puestos son debido a la extensión Bettercoments
* Pistas:
* Lo primero que hay que hacer es ver cómo se llama el “enlace” o nombre de las claves. Para ello usa:
* SHOW CREATE TABLE vinos;

?Ahora localiza el nombre de esa clave que ha creado Workbench (ibfk) y haz lo que sea necesario para hacer que la modificación sea restringida. O_ U_ _ _ _ _ R _ _ _ _ _ _ _ 
*/

-- ====================
--TODO A) Crea una base de datos llamada vino_db sobre vinos en España.
-- ====================
DROP DATABASE IF EXISTS vino_db;
CREATE DATABASE vino_db;
USE vino_db;

-- ====================
--TODO B) Añade a la base de datos anterior, dos tablas, una (vinos) con los campos: vino_id, descripción, nombre, bodega, web_bodega, precio, tipos_uva.
--TODO B.1) La otra tabla (regiones_vinicolas) es sobre las regiones vinícolas y debe incluir lo siguiente: región, área, hectáreas y producción. Elige justificadamente las características de cada atributo.
-- ====================

CREATE TABLE vinos (
    id INT UNSIGNED,
    nombre VARCHAR(50) NOT NULL,
    bodega VARCHAR(50) NOT NULL,
    descripcion TEXT NULL,
    web_bodega VARCHAR(255) NULL,
    precio DECIMAL(6,2) UNSIGNED NOT NULL,
    tipos_uva VARCHAR(150) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE regiones_vinicolas (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    region VARCHAR(100) NOT NULL UNIQUE,
    area VARCHAR(100) NULL,
    hectareas INT UNSIGNED NULL,
    produccion INT UNSIGNED NULL
);

-- ====================
--TODO C) Divide la tabla vinos anterior en dos, bodegas y vinos, separando los campos relacionados con cada una y añadiendo a la tabla vinos el campo bodega_id.
-- ====================

CREATE TABLE bodegas (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    web_bodega VARCHAR(255) NULL
);

ALTER TABLE vinos DROP COLUMN bodega;
ALTER TABLE vinos DROP COLUMN web_bodega;
ALTER TABLE vinos ADD COLUMN bodega_id INT UNSIGNED NOT NULL AFTER id;
-- ===================
--TODO D) Modifica el campo vino_id de la tabla vinos para que sea autoincrementable que será la clave primaria de nuestra tabla.
-- ===================

ALTER TABLE vinos MODIFY COLUMN id INT UNSIGNED AUTO_INCREMENT;

-- ===================
--TODO E) Añade una clave secundaria a la tabla bodegas (por ejemplo el nombre de la bodega).
-- ===================

ALTER TABLE bodegas ADD CONSTRAINT uq_bodega_nombre UNIQUE (nombre);

-- ===================
--TODO F) Modifica el tamaño del campo nombre en la tabla vinos a 60.
-- ===================

ALTER TABLE vinos MODIFY COLUMN nombre VARCHAR(60) NOT NULL,

-- ===================
--TODO G) Crea una clave ajena en la tabla vinos hacia la tabla bodega con su identificador.
-- ===================

ALTER TABLE vinos
ADD CONSTRAINT fk_vinos_bodegas
FOREING KEY (bodega_id) REFERENCES bodegas(id);

-- ===================
--TODO H) Modifica la clave ajena anterior para que la modificación sea restringida.
-- ===================

ALTER TABLE vinos DROP FOREIGN KEY fk_vinos_bodegas;

ALTER TABLE vinos
ADD CONSTRAINT fk_vinos_bodegas
FOREING KEY (bodega_id) REFERENCES bodegas(id)
ON UPDATE RESTRICT
ON DELETE RESTRICT;

-- ==============
-- * CORRECCION
-- ==============

-- a)

DROP DATABASE IF EXISTS vino_db;
CREATE DATABASE vino_db;
USE vino_db;

-- b)

CREATE TABLE IF NOT EXISTS vinos (
    vino_id INT,
    descripcion VARCHAR(100),
    nombre VARCHAR(30),
    bodega VARCHAR(30),
    web_bodega VARCHAR(100),
    precio DOUBLE,
    tipos_uva VARCHAR(30)
);

CREATE TABLE regiones_vinicolas (
    region VARCHAR(30),
    area VARCHAR(30),
    hectareas INT UNSIGNED,
    produccion INT
);

-- c)

DROP TABLE vinos;
CREATE TABLE IF NOT EXISTS vinos (
    vino_id INT,
    descripcion VARCHAR(100),
    nombre VARCHAR(30),
    precio DOUBLE,
    tipos_uva VARCHAR(30),
    bodega_id INT UNSIGNED
);

CREATE TABLE IF NOT EXISTS bodegas (
    bodega_id INT UNSIGNED,
    bodega VARCHAR(30),
    web_bodega VARCHAR(100)
);

-- d)

ALTER TABLE vinos MODIFY vino_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY;

-- e)

ALTER TABLE bodegas ADD UNIQUE KEY (bodega);

-- f)

ALTER TABLE vinos MODIFY nombre VARCHAR(60);
SELECT * FROM vinos; -- ver registros
SHOW COLUMNS FROM vinos; -- ver datos (mejor opción)

-- g)

ALTER TABLE bodegas ADD PRIMARY KEY (bodega_id);
ALTER TABLE vinos ADD FOREING KEY (bodega_id) REFERENCES bodegas(bodega_id);

-- h)

ALTER TABLE vinos DROP FOREING KEY vinos_ibfk_1;
ALTER TABLE vinos ADD FOREIGN KEY bodegas(bodega_id) REFERENCES bodegas(bodega_id) ON UPDATE RESTRICT; -- Revisar
-- para ver lo otro del nombre de la union

SHOW CREATE TABLE vinos;