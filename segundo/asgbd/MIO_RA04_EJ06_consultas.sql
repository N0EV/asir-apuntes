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

-- 7. ¿En qué polideportivos ha jugado el usuario 'Mechelle Moran'o 'Barry Todd'? nombre y ciudad de polideportivos y nombre y apellidos usuario
SELECT 
    u.nombre AS nombre,
    u.apellidos AS apellidos,
    p.ciudad,
    p.nombre
FROM usuarios u
INNER JOIN usuario_reserva ur
    ON u.id = ur.id_usuario
INNER JOIN reservas r
    ON ur.id_reserva = r.id
INNER JOIN pistas pi
    ON r.id_pista = pi.id
INNER JOIN polideportivos p
    ON pi.id_polideportivo = p.id
WHERE ((u.nombre = 'Mechele' AND u.apellidos = 'Moran') OR (u.nombre = 'Barry' AND u.apellidos 'Todd'))
AND ur.reservas = 1; -- Preguntar a Jesús porque esto no sale nada dado que los que asisten son pares y Mechele moran es impar

-- 8. ¿Cuántas pistas cerradas tiene el polideportivo 'NI'?
SELECT COUNT(*) AS total
FROM pistas p
INNER JOIN pistas_cerradas pc
    ON p.id = pc.id_pista
INNER JOIN polideportivos po
    ON p.id_polideportivo = po.id
WHERE po.nombre = 'NI';

-- 9. ¿Cuántos usuarios distintos han jugado en los polideportivos de Ponferrada en el último mes?
SELECT COUNT(DISTINCT ur.id_usuario) AS total_usuarios
FROM usuario_reserva ur
INNER JOIN reservas r
    ON ur.id_reserva = r.id
INNER JOIN pistas pi
    ON r.id_pista = pi.id
INNER JOIN polideportivos po
    ON pi.id_polideportivo = po.id
WHERE po.ciudad = 'Ponferrada'
  AND r.fecha_uso >= DATE_SUB(NOW(), INTERVAL 1 MONTH);

-- 10. ¿Cuál es el precio medio por tipo de pista en los polideportivos de Leon?
SELECT 
    pi.tipo,
    CONCAT(ROUND(AVG(pi.precio),2),' €') AS precio_medio
FROM pistas pi
INNER JOIN polideportivos po
    ON pi.id_polideportivo = po.id
WHERE po.ciudad = 'Leon'
GROUP BY pi.tipo;

-- 11. Cantidad de pistas de cada tipo y de cada precio.
SELECT
FROM
INNER JOIN
WHERE



-- 12. ¿Cuántas pistas cerradas tiene el polideportivo 'BR' y de qué tipo son?
