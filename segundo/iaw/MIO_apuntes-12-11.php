<?php
// EJ 1 enviados para practicar
$entero = 8;
$cadena = "hola";
$decimal = 4.4;
$booleano = true;

echo ("Este es un tipo entero $entero<br>");
var_dump($entero);
echo("<br>");
echo ("Esto es una cadena $cadena<br>");
var_dump($cadena);echo("<br>");
echo ("Esto es un decimal $decimal<br>");
var_dump($decimal);echo("<br>");
echo ("Esto es un booleano<br>");
var_dump($booleano);echo("<br>");
?>
<?php
// EJ 2
$num1 = 1;
$num2 = 2;

if ($num1 > 0 && $num2 > 0) {
    echo("Son positivas");
} elseif ($num1 < 0) {
    echo ("La primera es negativa");
} else {
    echo ("La segunda es negativa");
}

?>

<?php
// EJ 2 algo mas enrevesado
$num1 = 1;
$num2 = 2;

if ($num1 > 0 && $num2 > 0) {
    echo("Son positivas");
} else {
    if ($num1 < 0) {
        echo ("La primera es negativa<br>");
    }
    if ($num2 < 0) {
        echo("La segunda es negativa<br>");
    }
}
?>
<?php
// EJ 5
// primer fichero de la funcion

function mediaDeTodo(...$numeros) {
    $media = array_sum($numeros) / count($numeros);
    return $media;
}
// segundo fichero donde usamos la funcion
include "utilidades.php";

$media = mediaDeTodo(2,3,3,4);
echo ($media);

?>
<?php
// EJ 6



?>

<?php
// EJ 7
// nota el $_GET['ciudad'] ?? "Valladolid"; solo comprueba si lo que llega esta vacio o no definido

// Primer fichero formulario
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario</title>
</head>
<body>
    <h1>Formulario</h1>
    <form method="GET" action="utilidades.php">
        Ciudad: <input type="text" name="ciudad">
        <button type="submit">Enviar</button>
    </form>
</body>
</html>
<?php
// Segundo fichero
    echo($_GET["ciudad"]);
    $ciudad = $_GET['ciudad'] ?? "Valladolid";
    echo ("La ciudad es $ciudad");
?>
<?php
// EJ 8
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario</title>
</head>
<body>
    <h1>Formulario</h1>
    <form method="GET" action="utilidades.php">
        Primer numero: <input type="text" name="num1">
        Segundo numero: <input type="text" name="num2">
        <button type="submit">Enviar</button>
    </form>
</body>
</html>
<?php
// Segundo fichero EJ 8
    $num1 = $_GET["num1"];
    $num2 = $_GET["num2"];

    $suma = $num1 + $num2;
    $resta = $num1 - $num2;
    $multi = $num1 * $num2;
    $divi = $num1 / $num2;

    echo (" Suma: $suma");
     echo("<br>");
    echo (" Resta: $resta");
     echo("<br>");
    echo (" Multiplicación: $multi");
     echo("<br>");
    echo (" División: $divi");
    echo("<br>");
?>

