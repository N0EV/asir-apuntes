/* 
? Crear una BD "automoviles" que va a tener:
! IMPORTANTE: no vamos a crear claves primarias ni foráneas en la creación de la tabla, lo haremos al final, cuando tengamos todas las tablas creadas.
*/

DROP DATABASE IF EXISTS automoviles;
CREATE DATABASE automoviles;
USE automoviles;

-- TODO: Clientes (nif, nombre, direccion, telefono)
CREATE TABLE clientes (
    nif VARCHAR(9),
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    telefono VARCHAR(20)
);

-- TODO: Insertamos 4 registros
INSERT INTO clientes (nif, nombre, direccion, telefono)
VALUES 
  ('12345678A', 'Juan García', 'Calle Principal 123, Madrid', '+34 123 456 789'),
  ('87654321B', 'María López', 'Avenida Central 456, Barcelona', '+34 987 654 321'),
  ('11223344C', 'Carlos Ruiz', 'Plaza Mayor 789, Valencia', '+34 555 666 777'),
  ('55667788D', 'Ana Martín', 'Calle Secundaria 321, Sevilla', '+34 444 333 222');

-- TODO: Coches (matricula, marca, modelo, color, precio, nif) El precio solo podrá tener 2 decimales.
CREATE TABLE coches (
    matricula VARCHAR(8),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    color VARCHAR(50),
    precio DECIMAL(10,2),
    nif VARCHAR(9)
);

-- TODO: Insertamos 4 registros.
INSERT INTO coches (matricula, marca, modelo, color, precio, nif)
VALUES 
  ('1234ABC', 'Toyota', 'Corolla', 'Blanco', 25000.00, '12345678A'),
  ('5678DEF', 'Honda', 'Civic', 'Negro', 28500.50, '87654321B'),
  ('9012GHI', 'BMW', 'Series 3', 'Gris', 45000.00, '11223344C'),
  ('7890MNO', 'Volkswagen', 'Golf', 'Azul', 32000.25, '55667788D');

-- TODO: Revisiones (codigo, matricula, filtro, aceite, frenos)
-- TODO: En las revisiones se establece con 1 o 0 si hay que cambiar alguno de los componentes.
CREATE TABLE revisiones (
  codigo INT UNSIGNED,
  matricula VARCHAR(8),
  filtro BOOLEAN,
  aceite BOOLEAN,
  frenos BOOLEAN
);

-- TODO: Insertamos 4 registros.
INSERT INTO revisiones (matricula, filtro, aceite, frenos)
VALUES 
  ('1234ABC', TRUE, TRUE, FALSE),
  ('5678DEF', TRUE, FALSE, TRUE),
  ('9012GHI', FALSE, TRUE, TRUE),
  ('7890MNO', TRUE, TRUE, TRUE);

-- TODO: Creamos las claves primarias naturales (no subrrogadas) de las tablas.
ALTER TABLE revisiones MODIFY codigo INT UNSIGNED AUTO_INCREMENT PRIMARY KEY;
ALTER TABLE coches ADD PRIMARY KEY(matricula);
ALTER TABLE clientes ADD PRIMARY KEY(nif);

-- TODO: Establecemos en la tabla "revisiones" que el siguiente registro que se introduzca debe ser el 5 y no volver a empezar desde el 1.
ALTER TABLE revisiones AUTO_INCREMENT = 5;

-- TODO: Creamos las FK y las llamaremos como lo hace Workbench para tener una estructura idónea. Ej: la tabla "coches" tendrá una FK llamada "coches_ibfk_1" que haga referencia a lo que corresponda.
ALTER TABLE revisiones ADD CONSTRAINT revisiones_ibfk_1 FOREIGN KEY (matricula) REFERENCES coches(matricula);

-- TODO: Una vez completada la BD. Haced un backup/copia de seguridad de la BD y enviadla.

-- ================
-- * CORRECCION
-- ================
CREATE DATABASE IF NOT EXISTS automoviles 
  DEFAULT CHARACTER SET uft8
  COLLATE utf8_general_ci;

CREATE TABLE clientes (
  nif CHAR(9) NOT NULL,
  nombre VARCHAR(9) NOT NULL,
  direccion VARCHAR(50),
  telefono VARCHAR(20) NOT NULL
);

INSERT INTO clientes VALUES
('1111', 'Ignacio','Murcia','555-11-22-33'),
('2222', 'Julia','Murcia','555-11-22-33'),
/* Esto son datos da un  poco igual */

CREATE TABLE coches (
  matricula CHAR(7) NOT NULL,
  marca VARCHAR(20),
  modelo VARCHAR(20),
  color VARCHAR(20),
  precio DECIMAL(10,2) NOT NULL,
  nif CHAR(9) NOT NULL --venia de cliente
);

/* insertar registros lo que sea cumpliendo lo de arriba*/
INSERT INTO coches VALUES
('2222BB', 'seat', 'ibiza','blanco','12000.00','111'),




SET SQL_SAFE_UPDATE = 0; -- ESTO ES UNA MEDIDA DE SEGURIDAD CONTRA EL BORRADO
SET SQL_SAFE_UPDATE = 1;

CREATE TABLE revisiones (
  codigo INT NOT NULL,
  matricula CHAR(7) NOT NULL, -- viene de coches
  filtro TINYINT(1) DEFAULT '0',
  aceite TINYINT(1) DEFAULT '0',
  frenos TINYINT(1) DEFAULT '0'
);

/* INSERCION DE REGISTROS DE REVSIONES */
INSERT INTO revisiones VALUES
(1, '2222BBB',1,0,1),
/*los demas parecido*/

ALTER TABLE clientes ADD PRIMARY KEY(nif);
ALTER TABLE coches ADD PRIMARY KEY (matricula), ADD KEY nif(nif);
ALTER TABLE revisiones ADD PRIMARY KEY (codigo), ADD KEY matricula(matricula);

ALTER TABLE  revisiones MODIFY codigo INT NOT NULL AUTO_INCREMENT, AUTO_INCREMENT = 5;

ALTER TABLE coches ADD CONSTRAINT coches_ibfk_1 -- Añadir mote al cable
  FOREIGN KEY (nif)
  REFERENCES clientes(nif);

ALTER TABLE revisiones ADD CONSTRAINT revisiones_ibfk_1 -- Añadir mote al cable
  FOREIGN KEY (matricula)
  REFERENCES coches(matricula);