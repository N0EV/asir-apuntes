-- * BBDD a usar
USE tiendaonline;

-- ? a) Ingresos totales en lo que va de año
SELECT CONCAT(ROUND(SUM(cp.precio * cp.cantidad),2), ' ', '€') AS Total_ingresos
FROM carrito_producto cp
INNER JOIN carritos c 
    ON c.id = cp.id_carrito
WHERE c.finalizado = TRUE
    AND YEAR(c.fecha_creacion) = YEAR(CURDATE());

-- CORRECCION

SELECT CONCAT(ROUND(SUM(precio_total), 2 ), ' ', '€') AS ingresos_totales
FROM carritos
WHERE YEAR(fecha_creacion) = 2020
AND finalizado = 1;

-- ? b) Login, nombre y email de los usuarios que tienen carritos sin validar, ordenado por email
SELECT u.login, u.nombre, u.email
FROM usuarios u
INNER JOIN carritos c
    ON c.id_usuario = u.id
WHERE c.finalizado = FALSE
ORDER BY email;

-- CORRECCION
SELECT u.login, u.nombre, u.email
FROM usuarios u, carritos c
WHERE u.id = c.id_usuario
AND c.finalizado = 0
ORDER BY u.email;

-- ? c) Nombre de los productos que no se han vendido nunca, ordenado por nombre
SELECT p.nombre
FROM productos p
LEFT JOIN carrito_producto cp 
    ON cp.id_producto = p.id
WHERE cp.id_producto IS NULL
ORDER BY p.nombre;

-- OTRA FORMA
SELECT p.nombre
FROM productos p
WHERE p.id NOT IN (
    SELECT cp.id_producto
    FROM carrito_producto cp, carritos c
    WHERE cp.id_carrito = c.id
    AND c.finalizado = 1)
ORDER BY p.nombre;

-- ? d) Nombre y precio de los productos cuyo nombre empieza por 'A', ordenado por precio
SELECT p.nombre, p.precio
FROM productos p
WHERE p.nombre LIKE 'A%'
ORDER BY p.precio;

-- ? e) Nombre y precio de los productos cuyo precio está entre 100 y 200 Euros, ordenado por precio
SELECT p.nombre, p.precio
FROM productos p
WHERE p.precio BETWEEN 100 AND 200
ORDER BY precio;

-- ? f) Nombre de las secciones visitadas por el usuario cuyo login es 'cgomez'
SELECT DISTINCT s.nombre AS Nombre
FROM secciones s
INNER JOIN usuario_seccion us
    ON us.id_seccion = s.id
INNER JOIN usuarios u
    ON u.id = us.id_usuario
WHERE u.login = 'cgomez';

-- ? g) ¿Cuál fue la primera sección visitada por el usuario cuyo login es 'cgomez'?
SELECT s.nombre AS Nombre
FROM secciones s
INNER JOIN usuario_seccion us
    ON us.id_seccion = s.id
INNER JOIN usuarios u
    ON u.id = us.id_usuario
WHERE u.login = 'cgomez'
ORDER BY us.fecha ASC
LIMIT 1;

-- ? h) ¿Cuántas secciones tiene la página web?
SELECT COUNT(*) AS Total_secciones
FROM secciones;