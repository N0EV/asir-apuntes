CREATE DATABASE IF NOT EXISTS tienda_online;
USE tienda_online;

CREATE TABLE IF NOT EXISTS usuarios 
(
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT, /*UNSIGNED = entero positivo (sin signo negativo)*/
	login VARCHAR(50) NOT NULL UNIQUE,
	password VARCHAR(50) NOT NULL,
	nif VARCHAR(10) NOT NULL UNIQUE,
	email VARCHAR(50) UNIQUE,
	nombre VARCHAR(50),
	direccion VARCHAR(50),
	telefono VARCHAR(20)
);
CREATE TABLE IF NOT EXISTS secciones
(
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	codigo VARCHAR(50) UNIQUE NOT NULL,
	nombre VARCHAR(50) NOT NULL,
	descripcion VARCHAR(500),
	fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);
CREATE TABLE IF NOT EXISTS carritos
(
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
	precio_total FLOAT DEFAULT 0,
	finalizado BOOLEAN DEFAULT FALSE,
	datos_pago VARCHAR(50),
	id_usuario INT UNSIGNED NOT NULL REFERENCES usuarios
);
CREATE TABLE IF NOT EXISTS productos
(
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	codigo VARCHAR(10) UNIQUE NOT NULL,
	nombre VARCHAR(50) NOT NULL,
	descripcion VARCHAR(500),
	precio FLOAT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS usuario_seccion
(
	id_usuario INT UNSIGNED REFERENCES usuarios,
	id_seccion INT UNSIGNED REFERENCES secciones,
	fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
	PRIMARY KEY (id_usuario, id_seccion, fecha)
);

/*Utilizar REFERENCES es lo mismo que FOREIGN KEY:
	id_seccion INT UNSIGNED,
	id_producto INT UNSIGNED,
	FOREIGN KEY (id_seccion) REFERENCES secciones,
	FOREIGN KEY (id_producto) REFERENCES productos,
	
	y sabe que es el "id" de sección porque solo hay ese (es listo):
Si quisiera utilizar otra columna por si hay algún conflicto, tendría que usar esto:
"id_seccion_otra_columna INT UNSIGNED REFERENCES secciones(otra_columna)"
*/

CREATE TABLE IF NOT EXISTS seccion_producto
(
	id_seccion INT UNSIGNED REFERENCES secciones,
	id_producto INT UNSIGNED REFERENCES productos,
	PRIMARY KEY (id_seccion, id_producto)
);
CREATE TABLE IF NOT EXISTS carrito_producto
(
	id_carrito INT UNSIGNED REFERENCES carritos,
	id_producto INT UNSIGNED REFERENCES productos,
	cantidad INTEGER DEFAULT 0,
	precio FLOAT DEFAULT 0,
	PRIMARY KEY (id_carrito, id_producto)
);
