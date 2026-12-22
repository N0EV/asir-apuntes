<?php
// Día 04/12/26
// ============
// Funciones

// Contar desde un numero hasta otro.
function contar($desde, $hasta) {
    for($i = $desde; $i <= $hasta; $i ++){
        echo"$i,";
    }
}

contar(1,10);

// Funcion suma
function suma($a,$b) {
    $suma = $a + $b;
    return $suma;
}

$resultado = suma(3,4);
echo "$resultado";


// Funciones resta, divide, multiplica
function multiplica($a,$b) {
    $multiplica = $a * $b;
    return $multiplica;
}

$resultado = multiplica(3,4);
echo "Multiplica: $resultado";

function resta($a,$b){
    $resta = $a - $b;
    return $resta;
}
$resultado = resta(3,4);
echo "Resta: $resultado";

function divide($a,$b){
    $divide = $a / $b;
    return $divide;
}
$resultado = divide(3,4);
echo "Divide: $resultado";

// Ej Calculo de la hipotenusa de una triangulo
function calculaipotenusa($c1,$c2){
    $calc = $c1 * 2 + $c2 * 2;
    return sqrt($calc);
}

$h = calculaipotenusa(3,4);
echo "Hipotenusa: $h";

// todo: Revisar. lo de arriba

// Mas ejemplos
function saludar($nombre = "desconocido") {
    echo($nombre ."<br>");
}

saludar("pepe");
saludar ();

// Aplicado a lo que hemos echo antes
function potencia($base,$exponente=2) {
    return pow($base,$exponente);
}

function calculaipotenusa($c1,$c2){
    return sqrt(potencia($c1)+potencia($c2));
}

// Parámetros indefinidos

// Ej crear fun media pasar lista de notas y calcular si media numerica
function media(...$notas) {
    $total = 0;
    foreach($notas as $nota) {
        $total += $nota;
    }
    return $total / count($notas);
}

echo media(3,4,5,6,7,8,9);

// Conexiones a ficheros - Includes
// todo: mirar en el word

// funcion de suma de todos los numero de un numero a otro, dado por parametros

function sumartodos($desde,$hasta){
    $total = 0;
    for($i = $desde; $i <= $hasta; $i ++){
        $total += $i;
    }
    return $total;
}
$resultado = sumartodos(1,5);

// ? funcion tirar dado indicar numero de caras y numero de tiradas imprimiendo numero aleatorio de numero maximo indicado por numero de caras y numero de veces por las tiradas

function tirardado($caras,$tiradas) {
    for ($i=1; $i <= $tiradas; $i++) { 
        echo rand(1,$caras)."<br>";
    }
}

tirardado(6,6);

// ? retorno de la media de las tiradas

function tirardado($caras,$tiradas) {
    $total = 0;
    for ($i=1; $i <= $tiradas; $i++) { 
        // echo rand(1,$caras)."<br>";
        $total += rand(1,$caras);
    }
    $media = $total / $tiradas;
    return $media;
}

echo tirardado(6,6);

// Crear una funciona que se llame calcular y le pasamos 3 parametros, 1. operacion, 2. numero 1, 3. numero 2 y haremos sumar o restar

function calcular($operacion,$n1,$n2) {
    if($operacion == "Suma" || $operacion == "suma"){
        echo $n1 + $n2;
    } elseif ($operacion == "Resta" || $operacion == "resta") {
        echo $n1 - $n2;
    }
}

echo calcular("suma",1,1);