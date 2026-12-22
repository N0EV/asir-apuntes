/*
EJERCICIO 4 CONSULTAS

-- ESQUEMA:

    Autores     (#id, nombre, fecha_nacimiento, fecha_fallecimiento, nacionalidad)
    Obras       (#id, titulo, fecha, -id_museo)
    Museos      (#id, nombre, direccion, ciudad, pais)
    Obra_Autor  (#(-id_obra, -id_autor))
*/

-- ¿Cuántas obras hay en el museo del Prado?
SELECT COUNT(*) AS Total
FROM obras
INNER JOIN museos
    ON museos.id = obras.id_museo
WHERE museos.nombre = 'Prado';

-- ¿Cuántas obras ha creado Pablo Picasso?
SELECT COUNT(*) AS 'Obras de Pablo Picasso'
FROM obras AS o
INNER JOIN obra_autor oa
    ON oa.id_obra = o.id
INNER JOIN autores a
    ON a.id = oa.id_autor
WHERE a.nombre = 'Pablo Picasso';

-- Título de las obras que hay en el museo Reina Sofía, ordenado por título
SELECT o.titulo AS 'Título'
FROM obras o
INNER JOIN museos m
    ON m.id = o.id_museo
WHERE m.nombre = 'Reina Sofía'
ORDER BY o.titulo;

-- Nombre y dirección de los museos de España, ordenado por nombre
SELECT
    m.nombre AS Nombre,
    m.direccion AS Dirección
FROM museos m
WHERE m.pais = 'España'
ORDER BY m.nombre;

-- Título de la obra y autor de aquellas obras de autores extranjeros que se encuentran en España, ordenado por autor
SELECT
    o.titulo AS Título,
    a.nombre AS Autor
FROM obras o
INNER JOIN obra_autor oa
    ON oa.id_obra = o.id
INNER JOIN autores a
    ON a.id = oa.id_autor
INNER JOIN museos m
    ON m.id = o.id_museo
WHERE m.pais = 'España'
    AND a.nacionalidad NOT LIKE 'Españ%'
ORDER BY a.nombre;

-- ¿Cuántas obras las han realizado autores españoles?
SELECT COUNT(*) AS total
FROM obras o
INNER JOIN obra_autor oa
    ON oa.id_obra = o.id
INNER JOIN autores a
    ON a.id = oa.id_autor
WHERE a.nacionalidad LIKE 'Españ%';

-- ¿Cuántos museos hay?
SELECT COUNT(*) AS 'Total de Museos'
FROM museos;

-- ¿Cuántas obras hay en cada museo?
SELECT
    m.nombre AS Museo,
    COUNT(*) AS 'Total de obras'
FROM obras o
INNER JOIN museos m
    ON m.id = o.id_museo
GROUP BY m.id;

-- Nombre y fecha de creación de las obras creadas antes del año 2000, ordenado por fecha
SELECT
    o.titulo AS Nombre,
    o.fecha AS 'Fecha de creación'
FROM obras o
WHERE YEAR(o.fecha) < 2000
ORDER BY o.fecha;

-- Nombre y edad de los autores que siguen vivos en la actualidad
SELECT
    a.nombre AS Nombre,
    TIMESTAMPDIFF(YEAR, a.fecha_nacimiento, CURDATE()) AS Edad
FROM autores a
WHERE fecha_fallecimiento IS NULL;

-- Nombre y edad a la que murieron los autores ya fallecidos
SELECT
    a.nombre AS Nombre,
    TIMESTAMPDIFF(YEAR, a.fecha_nacimiento, a.fecha_fallecimiento) AS Edad
FROM autores a
WHERE a.fecha_fallecimiento IS NOT NULL;

-- ¿En qué mes nació Picasso?
SELECT MONTHNAME(a.fecha_nacimiento) AS 'Mes de nacimiento'
FROM autores a
WHERE a.nombre LIKE '%Picasso%';

-- Para cada obra de arte del museo del Prado, mostrar el título y el mes y año de creación
SELECT
    o.titulo AS 'Título',
    MONTHNAME(o.fecha) AS 'Mes de creación',
    YEAR(o.fecha) AS 'Año de creación'
FROM obras o
INNER JOIN museos m
    ON m.id = o.id_museo
WHERE m.nombre = 'Prado';