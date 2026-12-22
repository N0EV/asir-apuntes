-- LA TIENDA DE INFORMÁTICA
/*
-- +---------------------------+               +--------------------------------+
-- |     FABRICANTES           |               |             ARTICULOS          |
-- +---------------------------+               +--------------------------------+
-- | PK  codigo    int         | ||--------o{  | PK  codigo        int          |
-- |     nombre    varchar(50) |               |     nombre        varchar(50)  |
-- +---------------------------+               |     precio        int          |
--                                             | FK1 fabricante    int          |
--                                             +--------------------------------+
*/

-- * ============ EJERCICIOS ===============
--? 1.1. Obtener los nombres de los productos de la tienda.
SELECT nombre FROM articulos;
-- ? 1.2. Obtener los nombres y los precios de los productos de la tienda.
SELECT nombre, precio FROM articulos;
-- ? 1.3. Obtener el nombre de los productos cuyo precio sea menor o igual a 200.
SELECT nombre FROM articulos WHERE precio <= 200;
-- ? 1.4. Obtener todos los datos de los artículos cuyo precio esté entre los 60€ y los 120 € (Ambas cantidades incluidas).
SELECT * FROM articulos WHERE precio BETWEEN 60 AND 120;
SELECT * FROM articulos WHERE precio >= 60 AND precio <= 120;
-- ? 1.5. Obtener el nombre y el precio en pesetas (es decir, el precio en euros multiplicado por 166,386).
SELECT nombre, precio * 166.386 AS precio_pesetas FROM articulos;
-- ? 1.6. Seleccionar el precio medio de todos los productos.
SELECT AVG(precio) AS precio_medio FROM articulos;
SELECT ROUND(AVG(precio),2) AS PrecioMedio FROM articulos;
-- ? 1.7. Obtener el precio medio de los artículos cuyo código de fabricante sea 2.
SELECT AVG(precio) AS precio_medio FROM articulos WHERE fabricante = '2';
-- ? 1.8. Obtener el número de artículos cuyo precio sean mayor o igual a 180.
SELECT COUNT(*) FROM articulos WHERE precio >= 180;
-- ? 1.9. Obtener el nombre y precio de los artículos cuyo precio sea mayor o igual a 180 y ordenarlos descendentemente por precio, y luego ascendentemente por nombre.
SELECT nombre, precio FROM articulos WHERE precio >= 180 ORDER BY precio DESC, nombre ASC;
-- =========== UN POCO MAS DIFICIL ===============
-- ? 1.10. Obtener un listado completo de artículos, incluyendo por cada artículo los datos del artículo y de su fabricante.
SELECT * FROM articulos INNER JOIN fabricantes ON fabricantes.codigo = articulos.fabricante;
-- ? 1.11. Obtener un listado de artículos, incluyendo el nombre del artículo, su precio, y el nombre de su fabricante.
SELECT articulo.nombre, articulos.precio, fabricantes.nombre FROM articulos INNER JOIN fabricantes ON fabricantes.codigo = articulos.fabricante;
-- ? 1.12. Obtener el precio medio de los productos de cada fabricante, mostrando solo los códigos de fabricante.
SELECT AVG(precio), fabricante FROM articulos GROUP BY fabricante;
-- ? 1.13. Obtener el precio medio de los productos de cada fabricante, mostrando el nombre del fabricante.
SELECT fabricantes.nombre, AVG(articulos.precio) FROM fabricantes INNER JOIN articulos ON articulos.fabricante = fabricantes.codigo GROUP BY fabricante.nombre;
-- ? 1.14. Obtener los nombres de los fabricantes que ofrezcan productos cuyo precio medio sea mayor o igual a 150.
SELECT fabricantes.nombre, AVG(articulos.precio) AS PrecioMedio FROM fabricantes INNER JOIN articulos ON articulos.fabricante = nombre.fabricantes GROUP BY fabricantes.codigo HAVING PrecioMedio >= 150;