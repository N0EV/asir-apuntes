<?php
// EJ 9 Mayor de edad
$edad = $_GET["edad"] ?? "0";

if ($edad >= 18) {
    echo("Es mayor de edad");
} else {
    echo("Es menor de edad");
}

// EJ 12
//TODO -  Mirar a ver

// EJ 13
$nombre = $_POST['nombre'] ?? "";
$nota = $_POST['nota'] ?? 0;

echo("$nombre tiene un ");

if ( $nota < 5) {
    echo("suspenso");
} elseif ($nota < 10) {
    echo("aprobado");
} else {
    echo("sobresaliente");
}

// Nota media
$num1 = $_POST['nota1'] ?? 0;
$num2 = $_POST['nota2'] ?? 0;
$num3 = $_POST['nota3'] ?? 0;
$num4 = $_POST['nota4'] ?? 0;
$num5 = $_POST['nota5'] ?? 0;

$notas = [ $num1, $num2, $num3, $num4, $num5 ];

$min = 10;
$max = 0;
$sum = 0;


foreach ($notas as $nota) {
    if ($nota > $max) {
        $max = $nota;
    }
    if ($nota < $min) {
        $min = $nota;
    }
    $sum = $sum + $nota;
}

echo("La nota mínima es: $min");
echo("<br>");
echo("La nota máxima es: $max");
echo("<br>");
$media = $sum / count($notas);
echo("la nota media es $media");

// Ej 16
$horas = $_POST["horas"] ?? 0;
$horas = intval($horas);

$precio = $_POST["precio"] ?? 0;
$precio = floatval($precio);

// var_dump($precio);
//var_dump($horas);
$precio_final = $precio * $horas;

if ($precio_final >= 100) {
    $precio_final = $precio_final * 0.9;
}

echo($precio_final);