<!-- EJ 18 -->

<!-- formulario -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <form action="salida.php" method="post">
        Color favorito: <input type="text" name="color">
        <input type="submit" name="Enviar">
    </form>
</body>
</html>
<!-- salida -->
 <?php
$color = $_POST['color'] ?? '';

switch($color) {
    case "rojo":
        header("Location: rojo.php");
        break;
    case "azul":
        header("Location: azul.php");
        break;
    case "verde":
        header("Location: verde.php");
        break;
    default:
        header("Location: otro.php");
}
?>

<!-- Formulario con le mismo color-->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario</title>
</head>
    <?php
    $color = $_POST['color'] ?? '';
    ?>
<body style="background-color: <?= $color ?>;">
    <form action="formulario.php" method="post">
        Color favorito: <input type="text" name="color">
        <input type="submit" name="Enviar">
    </form>
</body>
</html>

<!-- Ej 19 -->
<!-- Foto en la nube -->

<!-- EJ 20 -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario</title>
</head>
<body>
    <form action="" method="post">
        Nombre: <input type="text" name="nombre"><br>
        email: <input type="text" name="email"><br>
        passwod: <input type="password" name="password"><br>
        passwod: <input type="password" name="password2"><br>
        <input type="submit" name="Enviar">
    </form>
    <?php
    $nombre = trim($_POST['nombre'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = trim($_POST['password'] ?? '');
    $password2 = trim($_POST['password2'] ?? '');

    $errores = [];

    if (empty($nombre)) {
        array_push($errores, "El nombre esta vacio");
    }
    if (!str_contains($email, "@")) {
        array_push($errores, "El email no tiene @");
    }
    if ($password != $password2) {
        array_push($errores, "La contraseñas no coinciden");
    }
    if (count($errores) == 0) {
        echo("Registro completo");
    } else {
        foreach($errores as $error) {
            echo("$error<br>");
        }
    }
    ?>
</body>
</html>