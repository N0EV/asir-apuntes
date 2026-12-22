# Tipos de datos en SQL (mariadb)
## Float
Este tipo de dato guarda números aproximados en formato binario de punto flotante, esto lo que quiere decir en español es que guarda datos en una especie de notación cientifica pero con el numero en binario.
Un ejemplo de esto seria el numero 6,25 que seria en binario = 110,01<sub>2</sub> = 1,1001<sub>2</sub> x 2<sup>2</sup>
Esto no deja si el número es grande o si no hay una representación binaria exacta que el número que queremos guardar no se pueda almacnear en el espacio asignado a el por lo que se hace una aproximación, dicha aproximación en el tipo de dato float es de 4 Bytes es decir 32 bits, con lo que tendremos 7 números significativos lo que esto significa que el número que estamos manejando teine 7 cifras de precisión.

Este tipo de dato se usa sobre todo en: datos gráficos, operaciones de gráficos 3D y cálculos en dispositivos con recursos limitados.

## Double
Este tipo de dato guarda números aproximados igual que el sitema de float pero en este caso aumenta tanto los bits almacenados como la precisión de dichos números.
En este caso la cantidad de Bytes aumenta a 8 o lo que es lo mismo 64 bits y la cantidad de números significativos pasa a ser de 15-17 cifras significativas en concreto en bits serian 52 bits se guardan explícitamente y 1 bit es implicito, esto de los 64 bits que hay.
Un ejemplo de ellos seria el número 6,25<sub>10</sub> = 110,01<sub>2</sub> = 1,1001<sub>2</sub> x 2<sup>2<sup>.

Este tipo de dato se usa sobre todo en: cálculso generales y científicos.

## Decimal
Este tipo de dato guarda números decimales de forma exacta, algunos ejemplos pueden ser precios de productos.
```sql
Decimal(M,N)
```
En el codigo que ves arriba la M indica el número total de digitos mientras que N significa el numero de decimales que contiene dicho número.

## Delete on cascade y Update en cascade
Estas dos opciones se suelen poner en claves foraneas para poder manejar los datos asociados a ellas en otras tablas.

- ON DELETE CASCADE: si eliminas un departamento, MariaDB elimina también los empleados que lo tienen asignado. Por ejemplo, DELETE FROM departamentos WHERE id = 10; elimina el departamento 10 y las filas de empleados con departamento_id = 10.

- ON UPDATE CASCADE: si cambias el valor del identificador del departamento, MariaDB actualiza automáticamente ese valor en los empleados relacionados. Si el departamento pasa de id = 10 a id = 20, sus empleados pasan de departamento_id = 10 a departamento_id = 20