<?php 

session_start();

require_once 'config/database.php';

$category = $_GET['category'] ?? '';

$stmt = $pdo->prepare(" SELECT products.*, categories.name FROM products JOIN categories ON products.category_id = categories.id WHERE categories.name = ? ");

$stmt->execute([$category]);

$products = $stmt->fetchAll(PDO::FETCH_ASSOC);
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
        <link rel="stylesheet" href="styles/book-grid.css">
        <link rel="stylesheet" href="styles/searchbar.css">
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
                    <div class="search-wrapper">
                        <input type="search" id="search" placeholder="Search a book" class="data-search">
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
            <nav>
                <ul>
                    <li><a href="index.php">All Books</a></li>
                    <li><a href="category.php?category=Adventure">Adventure</a></li>
                    <li><a href="category.php?category=Romance">Romance</a></li>
                    <li><a href="category.php?category=Drama">Drama</a></li>
                    <li><a href="category.php?category=Mystery">Mystery</a></li>
                </ul>
            </nav>
        </header>
        <main>
            <section class="book-grid">
                <?php foreach ($products as $product): ?>
                    <div class="book-piece">
                        <a href="product.php?id=<?= htmlspecialchars($product['id'])?>"><img src="<?= htmlspecialchars($product['image']) ?>" alt="<?= htmlspecialchars($product['title']) ?>"></a>
                        <div class="book-details">
                            <p class="book-title"> <?= htmlspecialchars($product['title']) ?> </p>
                            <p> <?= number_format($product['price'], 2, ',', '.') ?> EUR</p>
                        </div>
                    </div>
                <?php endforeach; ?>
            </section>
        </main>
        <script src="data/cart.js"></script>
        <script src="data/product.js"></script>
        <script src="scripts/sections/topMenu.js"></script>
        <script src="scripts/sections/searchbar.js"></script>
    </body>
</html>