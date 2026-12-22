-- * EJERCICIOS SQL

-- * EJERCICIO 1
/*
? Construir el comando para crear una base de datos de fotografías llamada fotobase y, dentro de la misma, una tabla llamada fotos con los campos fecha_hora de tipo date, id_foto de tipo numérico autoincremental, cámara para saber si es réflex, de móvil o compacta, autor de tipo char, tamaño de tipo entero y descripción de carácter opcional.
*/

DROP DATABASE fotobase;
CREATE DATABASE fotobase;
USE fotobase;

CREATE TABLE fotos (
    id_foto INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    fecha_hora DATETIME,
    autor CHAR(15),
    descripcion VARCHAR(250) DEFAULT NULL,
    -- Se podria poner también descripcion VARCHAR(255),
    camara ENUM('réflex', 'móvil', 'compacta'),
    tamano DECIMAL(4,2)
);

-- * EJERCICIO 2

/*
? Creación de la base de datos vuelta_ciclista. En la base crearemos la tabla corredor con los campos id_corredor que es clave principal de tipo entero y autoincremental, correo (clave secundaria de tipo cadena), fecha_nacimiento de tipo datetime, fecha_inscripcion de tipo timestamp e imagen de tipo BLOB por defecto a nulo.
*/

DROP DATABASE vuelta_ciclista;
CREATE DATABASE vuelta_ciclista;
USE vuelta_ciclista;

-- Ejemplo de no usar USE porque se te olvida puedes poner para crear las tablas CREATE TABLE vuelta_ciclista.corredor ();

CREATE TABLE corredores (
    id_corredor INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    correo CHAR(50) UNIQUE KEY,
    fecha_nacimiento DATETIME,
    fecha_inscripcion TIMESTAMP,
    imagen BLOB DEFAULT NULL
);

--* EJERCICIO 2.1

/*
? A continuación incluiremos las restricciones al final, primero borra la tabla corredor para poder ejecutar el script:
*/

DROP TABLE IF EXISTS vuelta_ciclista.corredores;
CREATE TABLE corredores (
    id_corredor INT UNSIGNED AUTO_INCREMENT,
    correo CHAR(50) UNIQUE KEY,
    fecha_nacimiento DATETIME,
    fecha_inscripcion TIMESTAMP,
    imagen BLOB DEFAULT NULL,
    PRIMARY KEY(id_corredor),
    UNIQUE KEY(correo)
);

--* EJERCICIO 3

/*
? A continuación crearemos una segunda tabla incluyendo restricciones de clave ajena y modificando atributos y restricciones: La nueva tabla se llama etapa y contiene los campos: id_etapa de tipo autonumérico clave primaria y no nulo, distancia de tipo numérico, origen y destino de tipo cadena, fecha de tipo fecha e id_ganador de tipo numérico y nulo, ya que en el momento de comenzar la vuelta no se conoce al ganador de cada etapa. Añadiremos las siguientes restricciones: una clave llamada k_ganador para la columna id_ganador, una clave única con el nombre k_ordes con los campos origen y destino y una clave ajena cuyo nombre será fk_ganador que a través del campo id_ganador referenciará al campo id_corredor de la tabla corredor, definiendo al eliminar el borrado con puesta a nulos y la actualización en cascada.
*/

CREATE TABLE IF NOT EXISTS etapas (
    id_etapa INT UNSIGNED AUTO_INCREMENT PRIMARY KEY NOT NULL,
    distancia INT UNSIGNED NOT NULL,
    origen VARCHAR(50),
    destino VARCHAR(50),
    fecha DATETIME
    id_ganador 
);

--* EJERCICIO 3.1

/*
?Ahora vamos a añadir el campo dorsal de tipo numérico y no nulo:
*/

ALTER TABLE etapas (

);

--* EJERCICIO 3.2

/*
? Modificaremos ahora la tabla corredor para que dicho campo sea clave secundaria:
*/

--* EJERCICIO 3.3

/*
? Por último, añadiremos en la tabla etapa la clave secundaria uk_etapa sobre los campos origen y destino:
*/