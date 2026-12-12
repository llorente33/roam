<?php

session_start();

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
        <link rel="stylesheet" href="styles/checkout-2.css">
    </head>
    <body>
        <main>
            <section>
                <div class="checkout-2-grid">
                    <div class="customer-to-purchase">
                        <h1><a href="index.php">ROAM</a></h1>
                        <p class="login-register"><a href="login.php"><span>Login</span></a> or <a href="register.php"><span>register</span></a></p>
                        <div>
                            <button class="order-as-guest-button js-place-order">Place order as guest</button>
                        </div>
                        <p class="membership-announcement">Members save a 5% on every purchase</p>
                    </div>
                    <div class="banner">
                        <img src="img/banners/banner-3.png">
                    </div>
                </div>
            </section>
        </main>
        <script type="module" src="scripts/checkout.js"></script>
    </body>
</html>