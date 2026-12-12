<?php

session_start();

$redirect = $_SESSION["redirect_after_auth"] ?? "index.php";

$_SESSION = [];

session_destroy();

header("Location: " . $redirect);
exit();

?>
