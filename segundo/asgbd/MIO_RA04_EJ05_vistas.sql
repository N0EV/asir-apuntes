/* TODO */
USE reservas;

-- 1. Muestra la cantidad de usuarios cuyo nombre empieza por la letra M
SELECT COUNT(*)
FROM usuarios
WHERE nombre LIKE 'M%';

-- 2. Muestra el nombre, apellidos y fecha_nacimiento de los usuarios cuyos apellidos tiene al menos 7 caracteres, ordenados por fecha_nacimiento.
SELECT
    nombre,
    apellidos,
    fecha_nacimiento
FROM usuarios
WHERE apellidos LIKE '______%' // Se puede hacer con char_lenght(apellidos) >= 7
ORDER BY fecha_nacimiento DESC;

-- 3. Muestra la cantidad de ciudades distintas de los usuarios.
SELECT COUNT(DISTINCT ciudad) AS 'cantidad'
FROM usuarios;

-- 4. Muestra el codigo y tipo de las pistas y el nombre y la dirección del polideportivo ordenados descendentemente por nombre de polideportivo
SELECT pi.codigo, pi.tipo, po.nombre, po.direccion
FROM polideportivo po, pistas pi
WHERE po.id_polideportivo = pi.id
ORDER BY po.nombre DESC;

-- 5. Muestra el codigo y tipo de las pistas abiertas
SELECT pi.codigo, pi.tipo
FROM pistas pi, pistas_abiertas pa
WHERE pi.id = pa.id_pista;

-- 6. Codigo de las pistas en las que se jugará en los proximos 20 días.
SELECT p.codigo
FROM pistas p, reservas r
WHERE p.id = r.id_pista
    AND r.fecha_uso BETWEEN CURDATE()
        AND DATE_ADD(CURDATE(), INTERVAL 20 DAY);
-- con subconsulta
SELECT codigo
FROM pistas
WHERE id IN (
    SELECT id_pista
    FROM reservas
    WHERE fecha_uso BETWEEN '2020-07-25 12:02:48'
        AND DATE_ADD('', INTEVAL 20 DAY)
);

-- 7. Dinero recaudado en las reservas de los últimos 6 meses
SELECT SUM(precio) AS 'dinero_recuadado'
FROM reservas
WHERE fecha_reserva BETWEEN DATE_SUB(CUDATE(), INTERVAL 6 YEAR)
    AND CURDATE();

-- 8. ¿Cuantas reservas se han jugado en los 30 días posteriores a su reserva?
SELECT COUNT(*)
FROM reservas
WHERE fecha_uso BETWEEN fecha_reservas
    AND DATE_ADD(fecha_reserva, INTERVAL 30 DAY);

-- 9. Muestra el codigo, tipo y nombre del polideportivo de las pistas cerradas
SELECT pi.codigo, pi.tipo, po.nombre
FROM pistas pi, polideportivos po, pistas_cerradas pc
WHERE pi.id_polideportivo = po.id
    AND pc.id_pista = pi.id
AND fecha_clausura IS NOT NULL;

-- 10. Muestra el nombre y la ciudad de los polideportivos que tiene pistas a las que no se les ha indicado el precio
SELECT po.nombre, po.ciudad
FROM polideportivos po, pistas p
WHERE po.id = p.id_polideportivo
    AND p.precio IS NULL;

-- 11. Muestra la cantidad de polideportivos que tienen pistas a las que no se  ha especificado el precio
SELECT COUNT(*)
FROM polideportivos, pistas
WHERE pistas.precio IS NULL;

-- 12. Nombre y apellidos de los usuarios que no han hecho ninguna reserva todavía
SELECT u.nombre, u.apellidos
FROM usuarios u
WHERE u.id NOT IN (
        SELECT id_usuario
        FROM usuario_reserva
);

-- 13. ¿Cuántas reservas se hicieron hace 2 años en los polideportivos de Ponferrada?
SELECT COUNT(*)
FROM reservas r, pistas p, polideportivos po
WHERE r.id_pista = p.id
    AND po.id = p.id_polideportivo
    AND po.nombre = 'Ponferrada'
    AND YEAR(fecha_reserva) = YEAR(DATE_SUB(fecha_reserva, INTERVAL 2 YEAR));