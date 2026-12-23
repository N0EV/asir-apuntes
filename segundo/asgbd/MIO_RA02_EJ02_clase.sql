USE reservas;

SELECT * FROM usuarios;
SHOW COLUMNS FROM usuarios;

INSERT INTO usuarios (dni, nombre, apellidos, email, fecha_nacimiento)
VALUES ('123456789A', 'Antonio', 'García', 'agarcia@gmail.com', '1990-12-12');

SELECT * FROM usuarios WHERE dni='123456789';

DELETE FROM usuarios WHERE id = '101';

UPDATE usuarios SET dni = '12345678A' WHERE id = '106';

UPDATE usuarios SET id = '101' WHERE id = 106;