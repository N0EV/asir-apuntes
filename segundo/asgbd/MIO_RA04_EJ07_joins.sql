/* //TODO - 
Utilizando la BBDD de “empresa” realiza las siguientes consultas. [Debería de estar construida del examen-prácticas si se quiere probar físicamente y se puede utilizar la web ‘generatedata’ para incluir datos demo.]
*/
CREATE DATABASE IF NOT EXISTS empresa;
USE empresa;

/* //TODO - 
Para ello deberás justificar si utilizas INNER JOIN, LEFT JOIN, RIGHT JOIN O UNION… y el por qué!
*/

-- 1. Listar las oficinas del este indicando para cada una de ellas su número, ciudad, números y nombres de sus empleados. Hacer una versión en la que aparecen sólo las que tienen empleados, y hacer otra en las que aparezcan las oficinas del este que no tienen empleados.
-- 2. Listar los pedidos mostrando su número, importe, nombre del cliente, y el límite de crédito del cliente correspondiente (todos los pedidos tienen cliente y representante).
-- 3. Listar los datos de cada uno de los empleados, la ciudad y región en donde trabaja.
-- 4. Listar las oficinas con objetivo superior a 600.000 €€ indicando para cada una de ellas el nombre de su director.
-- 5. Listar los pedidos superiores a 25.000 €€, incluyendo el nombre del empleado que tomó el pedido y el nombre del cliente que lo solicitó.
-- 6. Hallar los empleados que realizaron su primer pedido el mismo día en que fueron contratados. 
-- 7. Listar los empleados con una cuota superior a la de su jefe; para cada empleado sacar sus datos y el número, nombre y cuota de su jefe.
-- 8. Listar los códigos de los empleados que tienen una línea de pedido superior a 10.000 €€ o que tengan una cuota inferior a 10.000 €€.