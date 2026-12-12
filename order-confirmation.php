<?php

session_start();

$order_id = (int) ($_GET['id'] ?? 0);
$customer_id = (int) ($_GET['customer_id'] ?? 0);
?>

<!DOCTYPE html>
<html>
    <head>
        <title>ROAM</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="styles/general.css">
        <link rel="stylesheet" href="styles/header.css">
        <link rel="stylesheet" href="styles/order-confirmation.css">
    </head>
    <body>
        <header>
            <div class="header">
                <div class="left-section">
                    <div class="hamburguer-menu">
                        <button type="button" class="hamburguer-button">
                            <img class="header-icon" src="img/icons/hamburger-menu.svg">
                        </button>
                        <div class="dropdown-menu hamburguerDropdown">
                            <a href="index.php">All Books</a>
                            <a href="category.php?category=Adventure">Adventure</a>
                            <a href="category.php?category=Romance">Romance</a>
                            <a href="category.php?category=Drama">Drama</a>
                            <a href="category.php?category=Mystery">Mystery</a>
                        </div>
                    </div>
                </div>
                <div class="middle-section"><a href="index.php">ROAM</a></div>
                <div class="right-section">
                    <?php if (isset($_SESSION["customer_id"])): ?>
                        <div class="account-menu">
                            <button type="button" class="customer-name accountButton">
                                Hi, <?= htmlspecialchars($_SESSION["customer_name"]) ?>
                            </button>
                            <div class="dropdown-menu accountDropdown">
                                <a href="my-orders.php">My orders</a>
                                <a href="logout.php">Log out</a>
                            </div>
                        </div>
                    <?php else: ?>
                        <div>
                            <a href="login.php"><img class="header-icon" src="img/icons/login.svg"></a>
                        </div>
                    <?php endif; ?>
                    <a href="checkout.php" class="cart-container">
                        <img class="header-icon" src="img/icons/cart.svg">
                        <div class="cart-quantity js-cart-quantity">0</div>
                    </a>
                </div>
            </div>
        <header>
        <main>
            <div class="order-confirmation">
                <?php if (isset($_SESSION["customer_id"]) && $_SESSION["customer_id"] == $customer_id): ?>
                    <p>Thank you, <?= htmlspecialchars($_SESSION["customer_name"]) ?>! Your order with ID#<?= htmlspecialchars($order_id) ?> was placed successfully.</p>
                <?php else: ?>
                    <p>Thank you! Your order with ID#<?= htmlspecialchars($order_id) ?> was placed successfully.</p>
                <?php endif; ?>
                <a href="index.php"><p class="continue-browsing">Continue browsing</p></a>
            </div>
        <main>
        <script type="module" src="data/cart.js"></script>
        <script src="scripts/sections/topMenu.js"></script>
    </body>
</html>