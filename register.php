<?php

session_start();

require_once 'config/database.php';
require_once 'auth-redirect.php';

$error = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $name = $_POST["name"] ?? "";
    $surname = $_POST["surname"] ?? "";
    $email = $_POST["email"] ?? "";
    $password = $_POST["password"] ?? "";
    $password_hash = password_hash($password, PASSWORD_ARGON2ID);


    try {
        $check = $pdo->prepare(" SELECT id FROM customers WHERE email = ? ");
        $check->execute([$email]);

        if ($check->fetch()) {
            $error = "This email is already registered";
        } else {
            $stmt = $pdo->prepare(" 
                INSERT INTO customers(type, name, surname, email, password_hash) VALUES ('registered', ?, ?, ?, ?)
            ");

            $stmt->execute([$name, $surname, $email, $password_hash]);

            session_regenerate_id(true);

            $_SESSION["customer_id"] = $pdo->lastInsertId();
            $_SESSION["customer_name"] = $name;

            redirect_after_auth();
        }
    } catch (PDOException $error) {
        $error = "Registration failed. Please try again.";
    }
}
?>


<!DOCTYPE html>
<html>
    <head>
        <title>Roam</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="styles/general.css">
        <link rel="stylesheet" href="styles/header.css">
        <link rel="stylesheet" href="styles/login.css">
    </head>
    <body>
        <header>
            <div class="header">
                <div class="middle-section"><a href="index.php">ROAM</a></div>
            </div>
        </header>
        <main>
            <section class="division-grid">
                <div class="banner">
                    <img src="img/banners/banner-2.png">
                </div>
                <form class="form-grid" action="register.php" method="POST">
                    <div class="credentials-grid">
                        <label for="name">Name</label>
                        <input type="text" id="name" name="name" required>
                    </div>
                    <div class="credentials-grid">
                        <label for="surname">Surname</label>
                        <input type="text" id="surname" name="surname" required>
                    </div>
                    <div class="credentials-grid">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" required>
                    </div>
                    <div class="credentials-grid">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" required>
                    </div>
                    <div class="enter">
                        <?php if (!empty($error)): ?>
                            <p class="error-message"><?= htmlspecialchars($error)?></p>
                        <?php endif; ?>
                        <button type="submit">Register</button>
                    </div>
                </form>
            </section>
        </main>
    </body>
</html>