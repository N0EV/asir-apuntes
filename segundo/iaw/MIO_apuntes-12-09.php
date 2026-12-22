<?php
// Formularios junto con php
// Creado un fichero .php
?>
// Fruta existe comprobación php segundo fichero
    <?php
    $frutas = ["manzana", "pera", "sandia"];
    $frutaBuscada = $_GET['fruta'] ?? '';

    if (in_array($frutaBuscada,$frutas)) {
        echo "<h2> Fruta existe </h2>";
    } else {
        echo "<h2> Fruta no existe </h2>";
    }

// array asociativo para indicar precio
    $frutaBuscada = $_GET['fruta'] ?? '';
    $frutas = array(
        "manzana" => 50,
        "pera" => 40,
        "sandia" => 20
    );
    $fruta = $_GET["fruta"] ?? '' ;
    if (isset($frutas[$fruta])) {
        $precio = $frutas[$fruta];
        echo "$fruta vale $precio";
    } else {
        echo "fruta no econtrada";
    }
// Recorrido clave valor
//formulario:
<body>
    <h1>Buscador de Frutas</h1>
    <form method="GET" action="buscar.php">
        Alumno: <input type="text" name="fruta"><br>
        Becado si: <input type="radio"name="radiobutton"><br>
        Becado no: <input type="radio"name="radiobutton"><br>
        Matriculado: <input type="checkbox" name="boton"><br>
        Ciudad:
        <select name="lista">
            <option value="Salamanca">Salamanca</option>
            <option value="Zamora">Zamora</option>
        </select><br>
    <button type="submit">Buscar Fruta</button><br>
    </form>
</body>
// Accion
foreach($_GET as $datos => $dato) {
        echo("$datos --> $dato<br>");
    }

