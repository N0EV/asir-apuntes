/*
TODO Restriccciones:

TODO: [X] Se quiere almacenar información sobre los libros de los que se dispone: título, editorial, número de páginas y un resumen breve).
TODO: [X] Se almacenará información sobre los autores: nombre, apellidos, fecha de nacimiento, fecha de fallecimiento, nacionalidad y un breve resumen de su vida.
TODO: [X] De todos aquellos que se hagan socios de esta biblioteca se les hará una ficha con los siguientes datos: nombre, apellidos, fecha de nacimiento, dirección, teléfono y e-mail.
TODO: [X] Por último, se quiere almacenar todos los libros que cogen prestados los socios para saber quién tiene un determinado libro en cada momento y para conocer que lectores han leído.(tenido) alguna vez un libro determinado. Será interesante saber si un libro está actualmente en préstamo, desde cuándo se ha prestado, cuándo se devuelve, y el tiempo permitido de préstamo.
*/

DROP TABLE IF EXISTS biblioteca;
CREATE DATABASE biblioteca;
USE biblioteca;

-- CREACIÓN TABLAS

CREATE TABLE socios (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(200) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    email VARCHAR(200) NOT NULL UNIQUE,
    direccion VARCHAR(50) NOT NULL,
    telefono VARCHAR(12) NOT NULL,
);

CREATE TABLE libros (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    editorial VARCHAR(100) NOT NULL,
    numero_paginas SMALLINT UNSIGNED NOT NULL,
    resumen TEXT NULL
);

CREATE TABLE autores (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    fecha_fallecimiento DATE NULL,
    nacionalidad VARCHAR(50) NOT NULL,
    biografia TEXT NULL
);

CREATE TABLE libro_autor (
    id_libro INT UNSIGNED NOT NULL,
    id_autor INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_libro, id_autor)
    FOREIGN KEY (id_libro) REFERENCES libros(id) ON DELETE CASCADE,
    FOREING KEY (id_autor) REFERENCES autores(id) ON DELETE CASCADE
);

CREATE TABLE prestamos (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_socio INT UNSIGNED NOT NULL,
    id_libro INT UNSIGNED NOT NULL,
    fecha_prestamo DATE NOT NULL,
    dias_permitidos TINYINT UNSIGNED NOT NULL DEFAULT 14,
    fecha_devolucion DATE NULL,
    FOREIGN KEY (id_socio) REFERENCES socios(id) ON DELETE CASCADE,
    FOREIGN KEY (id_libro) REFERENCES libros(id) ON DELETE CASCADE
);

-- ===============
-- * CORRECCION
-- ===============

