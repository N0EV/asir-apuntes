-- TODO: Ejercicio programador.

CREATE DATABASE IF NOT EXISTS proyectos;
USE proyectos;

CREATE TABLE IF NOT EXISTS programador (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(25),
    apellidos VARCHAR(25),
    fecha_comienzo DATE DEFAULT (CURRENT_DATE),
    especialidad ENUM('programador', 'analista', 'jefe')
);

INSERT INTO `programador` (`nombre`,`apellidos`,`fecha_comienzo`,`especialidad`)
VALUES
  ("Emery","Montoya","2025-12-29","analista"),
  ("Lucius","Baxter","2027-01-08","programador"),
  ("Francis","Byers","2026-05-19","jefe"),
  ("Emmanuel","Cobb","2027-08-10","programador"),
  ("Xavier","Hernandez","2027-01-22","analista"),
  ("Hilda","Paul","2026-11-18","programador"),
  ("Mari","Fisher","2027-01-20","programador"),
  ("Phelan","Guthrie","2026-11-23","analista"),
  ("Samson","Hodge","2026-05-11","analista"),
  ("Isabelle","Sanders","2026-01-17","analista");

SELECT * FROM programador;

INSERT INTO `programador` (`nombre`,`apellidos`,`especialidad`)
VALUES ("Quemby","O'donnell","jefe");