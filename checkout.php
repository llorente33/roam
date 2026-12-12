<?php

session_start();

$_SESSION["redirect_after_auth"] = $_SERVER["REQUEST_URI"];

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
        <link rel="stylesheet" href="styles/checkout.css">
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
                            <?php if ($_SESSION["customer_id"] !== 4): ?>
                                <div class="dropdown-menu accountDropdown">
                                    <a href="my-orders.php">My orders</a>
                                    <a href="logout.php">Log out</a>
                                </div>
                            <?php else: ?>
                                <div class="dropdown-menu accountDropdown">
                                    <a href="all-orders.php">Track orders</a>
                                    <a href="logout.php">Log out</a>
                                </div>
                            <?php endif; ?>
                        </div>
                    <?php else: ?>
                        <div>
                            <a href="login.php"><img class="header-icon" src="img/icons/login.svg"></a>
                        </div>
                    <?php endif; ?>
                    <a class="cart-container">
                        <img class="header-icon" src="img/icons/cart.svg">
                        <div class="cart-quantity js-cart-quantity">0</div>
                    </a>
                </div>
            </div>
        </header>
        <main>
            <div class="checkout-grid">
                <div class="order-summary js-order-summary">
                    
                </div>
                <div class="payment-grid">
                    <?php if (isset($_SESSION["customer_id"])): ?>
                        <div class="payment-summary js-payment-summary-registered" data-customer-id="<?= htmlspecialchars($_SESSION["customer_id"]) ?>">
                        </div>
                    <?php else : ?>
                        <div class="payment-summary js-payment-summary">
                        </div>
                    <?php endif; ?>
                    <?php if (isset($_SESSION["customer_id"])): ?>
                        <div class="continue-to-payment-button-container">
                            <button class="continue-to-payment-button js-place-order">Place order</button>
                        </div>
                    <?php else: ?>
                    <div class="continue-to-payment-button-container">
                        <a href="checkout-2.php"><button class="continue-to-payment-button">Continue</button></a>
                    </div>
                    <?php endif; ?>
                </div>
        </main>
        <script type="module" src="scripts/checkout.js"></script>
        <script src="scripts/sections/topMenu.js"></script>
    </body>
</html>