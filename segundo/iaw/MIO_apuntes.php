<?php
// Dia 02 de Diciembre

// Ej listado de asignaturas
$asignaturas = ["lengua", "mates", "quimica", "filosia", "biologia"];

foreach($asignaturas as $asignatura) {
    echo "$asignatura<br>";
}

// Ej asignatura filosofia
$asignaturas = ["lengua", "mates", "quimica", "filosofia", "biologia"];

foreach($asignaturas as $asignatura) {
    if($asignatura == "filosofia"){
        echo "$asignatura<br>";
        break;
    }
echo "$asignatura<br>";
}

// Ej 3 Modificar el ejercicio y que si hay cuatro asignaturas o encuentre "filosofia".

$asignaturas = ["lengua", "filosofia", "quimica", "mates", "biologia"];
$contado = 0;

foreach($asignaturas as $asignatura) {
    $contado ++;
    if($asignatura == "filosofia" || $contado == 4){
        echo "$asignatura<br>";
        break;

    }
echo "$asignatura<br>";
}

// * Array asociativos
// ? Ejemplo

$persona = [
    "nombre" => "Juan",
    "edad" => 30,
    "ciudad" => "Madrid"
];

echo "NOMBRE: $persona[nombre]<br>";
echo "EDAD: $persona[edad] <br>";
echo "CIUDAD: $persona[ciudad]";
// TODO: MIRAR LO DE $persona[ciudad] para ver porque no hacen falta comillas.

// Array asociativo dentro de otro
$estudiante = [ 
    "nombre" => "Ana", 
    "notas" => [8, 9, 7, 10], # esto es un array 
    "contacto" => [		# esto es un array asociativo anidado 
        "email" => "ana@email.com", 
        "telefono" => "123-456-789" 
    ] 
];

echo("-------------------- NOTAS ----------------"."<br>");
$listanotas = $estudiante["notas"];
echo("Nota 1: $listanotas[0]"."<br>");
echo("Nota 2: $listanotas[1]"."<br>");
echo("Nota 3: $listanotas[2]"."<br>");
echo("Nota 4: $listanotas[3]"."<br>");
echo("----------------- DATOS -------------"."<br>");
echo("NOMBRE: ". $estudiante["nombre"] . "<br>");
$listacontacto = $estudiante["contacto"];
echo("EMAIL: " . $listacontacto["email"] . "<br>");
echo("TELEFONO: " . $listacontacto["telefono"] . "<br>");

// Recorrido

$persona = [
    "nombre" => "Carlos",
    "edad" => 23,
    "profesion" => "Ingeniero"
];

foreach($persona as $clave => $valor) {
    echo("$clave es $valor <br>");
}

// Ej formulario con foereach
$nombre = "Noe";
$edad = 24;
$profesion = "estudiante";

$persona = [
    "nombre" => "$nombre",
    "edad" => $edad,
    "profesion" => "$profesion"
];

foreach($persona as $clave => $valor) {
    echo("$clave es $valor <br>");
}


// EJ imprimir un array eliminar y volver a sacar
$elementos = [
    "uno" => "hola",
    "dos" => "adios",
    "tres" => 3,
    "cuatro" => 4
];

echo($elementos["uno"]);
unset($elementos["uno"]);
echo($elementos["uno"]);

// Ej calcular la nota media de cada alumno y encontrar la persona que tiene la nota media mas alta y la nota media mas baja.


$alumnos = [
    "Carlos" => [7, 8, 6, 9, 5],
    "Ana" => [9, 10, 8, 9, 10],
    "Luis" => [4, 5, 6, 3, 7],
    "Marta" => [8, 7, 9, 10, 8],
    "Pedro" => [5, 6, 4, 7, 5]
];

$notaminima = 10;
$notamaxima = 0;

foreach($alumnos as $alumno => $valor){
    //echo("Alumno: $alumno tiene ". array_sum($valor). "<br>");
    $medianotas = array_sum($valor) /5;
    echo("nota media de $alumno es: " . "$medianotas" . "<br>");
    if($medianotas > $notamaxima) {
        echo("la nota media es mayor que $medianotas de $alumno" . "<br>");
    }
    if ($medianotas < $notaminima) {
        echo("La nota media es menor ");
    }
}