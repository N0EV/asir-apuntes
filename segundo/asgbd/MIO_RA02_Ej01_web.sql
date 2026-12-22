DROP DATABASE IF EXISTS ecomercio;
CREATE DATABASE ecomercio;

USE ecomercio;

--TABLA USUARIOS
CREATE TABLE usuarios (
	id INT UNSIGNED auto_increment PRIMARY KEY,
    login VARCHAR(50) NOT NULL,
    password VARCHAR(60) NOT NULL,
    nif CHAR(20) NOT NULL,
    email VARCHAR(50),
    nombre VARCHAR(50),
    direccion VARCHAR(255),
    telefono VARCHAR(50),
    CONSTRAINT uq_usuarios_login UNIQUE (login),
    CONSTRAINT uq_usuarios_nif UNIQUE (nif)
);
-- TABLA SECCIONES 
CREATE TABLE secciones (
    id INT UNSIGNED auto_increment PRIMARY KEY,
    codigo VARCHAR(20),
    nombre VARCHAR(50),
    descripcion VARCHAR(255),
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
);
-- TABLA CARRITOS
CREATE TABLE carritos (
    id INT UNSIGNED auto_increment PRIMARY KEY,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    precio_total INT UNSIGNED,
    finalizado BOOLEAN NOT NULL DEFAULT TRUE,
    datos_pago VARCHAR(200),
    FOREIGN KEY id_usuario REFERENCES usuarios(id)
);
-- TABLA PRODUCTOS
CREATE TABLE productos (
    id INT UNSIGNED auto_increment PRIMARY KEY,
    codigo VARCHAR(250) UNIQUE,
    nombre VARCHAR(50),
    descripcion VARCHAR(50),
    precio DECIMAL(4,2)
);
-- TABLA UNION USUARIO / SECCION
CREATE TABLE usuario_seccion (
    id_usuario INT UNSIGNED NOT NULL,
    id_producto INT UNSIGNED NOT NULL,
    fecha DATETIME,
    PRIMARY KEY (id_usuario, id_producto),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);
-- TABLA UNION SECCION / PRODUCTO
CREATE TABLE seccion_producto (
    id_seccion INT UNSIGNED NOT NULL,
    id_producto INT UNSIGNED NOT NULL,
    FOREIGN KEY (id_seccion) REFERENCES secciones(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);
-- TABLA UNION CARRITO / PRODUCTOS
CREATE TABLE carrito_producto (
    id_carrito INT UNSIGNED NOT NULL,
    id_producto INT UNSIGNED NOT NULL,
    cantidad INT UNSIGNED,
    precio DECIMAL(4,2) NOT NULL,
    FOREIGN KEY (id_carrito) REFERENCES carritos(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);

-- * =============== CORRECCION ======================= 

CREATE DATABASE IF NOT EXISTS tienda_web;
USE tienda_web;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    login VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    nif VARCHAR(10) NOT NULL UNIQUE,
    email VARCHAR(50) UNIQUE,
    nombre VARCHAR(50),
    direccion VARCHAR(50),
    telefono VARCHAR(12)
);

CREATE TABLE IF NOT EXISTS secciones (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(500),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP() -- ESTO ES UNA FUNCION PORLO QUE TIEEN QUE TENER ()
);

CREATE TABLE IF NOT EXISTS carritos (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    precio_total FLOAT DEFAULT 0,
    finalizado BOOLEAN DEFAULT FALSE,
    datos_pago VARCHAR(50),
    id_usuario INT UNSIGNED NOT NULL REFERENCES usuarios -- OTRA FORMA DE PONER LAS REFERENCIAS DE FOREIGN KEY
);

CREATE TABLE IF NOT EXISTS productos (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(500),
    precio FLOAT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS usuario_seccion (
    id_usuario INT UNSIGNED REFERENCES usuarios,
    id_seccion INT UNSIGNED REFERENCES secciones,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    PRIMARY KEY (id_usuario, id_seccion)
);

CREATE TABLE IF NOT EXISTS seccion_producto (
    id_seccion INT UNSIGNED REFERENCES secciones,
    id_producto INT UNSIGNED REFERENCES productos,
    PRIMARY KEY (id_seccion, id_producto)
);

CREATE TABLE IF NOT EXISTS carrito_producto (
    id_carrito INT UNSIGNED,
    id_producto INT UNSIGNED,
    cantidad INT DEFAULT 0,
    precio FLOAT DEFAULT 0,
    PRIMARY KEY (id_carrito, id_producto),
    FOREIGN KEY (id_carrito) REFERENCES carritos(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);