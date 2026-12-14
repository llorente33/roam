
<?php

session_start();

require_once 'config/database.php';
require_once 'auth-redirect.php';

$error = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $email = $_POST["email"] ?? "";
    $password = $_POST["password"] ?? "";

    $stmt = $pdo->prepare("
        SELECT id, name, email, password_hash
        FROM customers
        WHERE email = ? AND type = 'registered'
    ");

    $stmt->execute([$email]);

    $customer = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($customer) {

        if (password_verify($password, $customer["password_hash"])) {

            session_regenerate_id(true);

            $_SESSION["customer_id"] = $customer["id"];
            $_SESSION["customer_name"] = $customer["name"];

            redirect_after_auth();

        } else {
            $error = "Incorrect password";
        }

    } else {
        $error = "Customer not found";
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
                    <img src="img/banners/banner-1.png">
                </div>
                <form class="form-grid" action="login.php" method="POST">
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
                        <button type="submit">Login</button>
                        <p>Not a member? Register <a href="register.php">here</a></p>
                    </div>
                </form>
            </section>
        </main>
    </body>
</html>