<?php

session_start();

require_once 'config/database.php';

$stmt = $pdo->query("
    SELECT o.id AS order_id,
        o.customer_id,
        o.total,
        o.status,
        o.created_at,
        oi.quantity,
        oi.price,
        do.delivery_days,
        p.title,
        p. image
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.id
    JOIN products p ON p.id = oi.product_id
    JOIN delivery_options do ON oi.delivery_option_id = do.id
    ORDER BY o.id DESC
");

$rows = $stmt->fetchAll(PDO::FETCH_ASSOC);

$orders = [];
foreach ($rows as $row) {
    $oid = $row['order_id'];
    if (!isset($orders[$oid])) {
        $orders[$oid] = ['customer_id' => $row['customer_id'], 'order_date' => $row['created_at'], 'delivery_days' => $row['delivery_days'],'status' => $row['status'], 'total' => $row['total'], 'items' => []];
    }
    $orders[$oid]['items'][] = [
        'title'    => $row['title'],
        'image'    => $row['image'],
        'quantity' => $row['quantity'],
        'price'    => $row['price'],
    ];
}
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
        <link rel="stylesheet" href="styles/my-orders.css">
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
                    <a href="checkout.php" class="cart-container">
                        <img class="header-icon" src="img/icons/cart.svg">
                        <div class="cart-quantity js-cart-quantity">0</div>
                    </a>
                </div>
            </div>
        </header>
        <main>
        <?php foreach ($orders as $order_id => $order): ?>
            <h2>Order #<?= htmlspecialchars($order_id) ?></h2>
            <ul class="order-details-flex">
                <?php if ($order['customer_id'] === null): ?>
                    <li>Unregistered user</li>
                <?php else: ?>
                    <li>Customer ID: <?= htmlspecialchars($order['customer_id']) ?></li>
                <?php endif; ?>
                <li>Order date: <span class="js-order-date"><?= htmlspecialchars($order['order_date']) ?></span></li>
                <li>Total: <?= htmlspecialchars($order['total']) ?> EUR</li>
                <?php foreach ($order['items'] as $item): ?>
                    <li><?= htmlspecialchars($item['quantity']) ?> &times; <?= htmlspecialchars($item['title']) ?> &#64; <?= htmlspecialchars($item['price']) ?> EUR</li>
                <?php endforeach; ?>
                <li>Estimated delivery date: <span class="js-delivery-date"><?= htmlspecialchars($order['delivery_days']) ?></span></li>
                <li>Status: <?= htmlspecialchars(ucfirst($order['status'])) ?></li>
            </ul>
        <?php endforeach; ?>
        <?php if (empty($orders)): ?>
            <p>No orders yet.</p>
        <?php endif; ?>
        </main>
        <script src="scripts/sections/topMenu.js"></script>
        <script type="module" src="scripts/sections/dates.js"></script>
    </body>
</html> 