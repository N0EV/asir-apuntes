/* TODO */
USE reservas;

-- 1. Nombre y apellidos de los usuarios que no han hecho ninguna reserva todavía
SELECT u.nombre, u.apellidos
FROM usuarios u
WHERE NOT EXISTS (
    SELECT 1
    FROM usuario_reserva ur
    WHERE ur.id_usuario = u.id
);

-- con not in
SELECT u.nombre, u.apellidos
FROM usuarios u
WHERE u.id NOT IN (
    SELECT id_usuario
    FROM usuario_reservas
);

-- 2. ¿Cuántas reservas se hicieron hace 2 años en los polideportivos de Ponferrada?
SELECT COUNT(*) AS Total
FROM reservas r
INNER JOIN pistas p
    ON p.id = r.id_pista
INNER JOIN polideportivos po
    ON p.id_polideportivo = po.id
WHERE po.ciudad = 'Ponferrada'
    AND YEAR(r.fecha_reserva) = DATE_SUB(CURDATE(), INTERVAL 2 YEAR);

-- 3. ¿Cuántos usuarios han hecho al menos una reserva en los últimos dos años?
SELECT COUNT(DISTINCT ur.id_usuario) AS total_usuarios
FROM usuario_reserva ur
INNER JOIN reservas r
    ON ur.id_reserva = r.id
WHERE r.fecha_reserva >= DATE_SUB(CURDATE(), INTERVAL 2 YEAR);

-- 4. Mostrar cuántas reservas se han hecho en cada polideportivo de Ponferrada y León. Mostrar para cada uno el nombre y la ciudad donde está
SELECT
    po.ciudad,
    po.nombre,
    COUNT(*) AS total_reservas
FROM polideportivos po
INNER JOIN pistas p
    ON po.id = p.id_polideportivo
INNER JOIN reservas r
    ON p.id = r.id_pista
WHERE po.ciudad IN ('Ponferrada','León')
GROUP BY po.id, po.nombre, po.ciudad
ORDER BY po.ciudad;

-- 5. Si el 10% del dinero de las reservas se usa para mantenimiento de las pistas reservadas, ¿Cuánto dinero se destino a mantener las pistas de tenis de Ponferrada el año pasado?
SELECT
    SUM(r.precio) * 0.10 AS dinero_mantenimiento
FROM reservas r
INNER JOIN pistas p
    ON r.id_pista = p.id
INNER JOIN polideportivos po
    ON p.id_polideportivo = po.id
WHERE po.ciudad = 'Ponferrada'
    AND p.tipo = 'tenis'
    AND YEAR(r.fecha_reserva) = YEAR(CURDATE) - 1;

-- 6. Nombre y apellidos del usuario que hizo la última reserva
SELECT u.nombre , u.apellidos
FROM usuarios u
INNER JOIN usuario_reserva ur
    ON u.id = ur.id_usuario
INNER JOIN reservas r
    ON ur.id_reserva = r.id
ORDER BY r.fecha_reserva DESC
LIMIT 1;

-- -- 7. ¿En qué polideportivos ha jugado el usuario 'Mechelle Moran'o 'Barry Todd'? nombre y ciudad de polideportivos y nombre y apellidos usuario

-- 8. ¿Cuántas pistas cerradas tiene el polideportivo 'NI'?

-- 9. ¿Cuántos usuarios distintos han jugado en los polideportivos de Ponferrada en el último mes?

-- 10. ¿Cuál es el precio medio por tipo de pista en los polideportivos de Leon?

-- 11. Cantidad de pistas de cada tipo y de cada precio.

-- 12. ¿Cuántas pistas cerradas tiene el polideportivo 'BR' y de qué tipo son?