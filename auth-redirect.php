<?php

function redirect_after_auth(): void
{
    $redirect = $_SESSION["redirect_after_auth"] ?? "index.php";

    unset($_SESSION["redirect_after_auth"]);

    $path = parse_url($redirect, PHP_URL_PATH);

    if (
        !is_string($path) ||
        !preg_match('/\.php$/i', $path) ||
        str_starts_with($redirect, '//')
    ) {
        $redirect = "index.php";
    }

    header("Location: " . $redirect);
    exit();
}

?>