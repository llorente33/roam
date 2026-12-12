<?php

require_once 'config/database.php';

session_start();
header('Content-Type: application/json');

function respond(bool $success, array $payload, int $status = 200): void
{
    http_response_code($status);
    echo json_encode(array_merge(['success' => $success], $payload));
    exit;
}

$json = file_get_contents('php://input');
$summary = json_decode($json, true);

if ($summary === null) {
    respond(false, ['error' => 'Invalid order data'], 400);
}

if (!isset($summary['total']) || !is_numeric($summary['total']) || $summary['total'] <= 0) {
    respond(false, ['error' => 'Invalid total'], 400);
}

$customer_id = $summary['customerId'] ?? $_SESSION['customer_id'] ?? null;
$total = round($summary['total'], 2);
$cart = $summary['cart'];


try {
    $pdo->beginTransaction();

    $stmt = $pdo->prepare("
        INSERT INTO orders (customer_id, total) VALUES (?,?)
    ");

    $stmt->execute([$customer_id, $total]);


    $order_id = $pdo->lastInsertId();

    $item_stmt = $pdo->prepare("
        INSERT INTO order_items (order_id, product_id, quantity, price, delivery_option_id) VALUES (?,?,?,?,?)
    ");

    foreach ($cart as $item) {
        $product_id = $item['productId'];
        $quantity = $item['quantity'];
        $price = $item['productPrice'];
        $delivery_option_id = $item['deliveryOptionId'];

        $item_stmt->execute([$order_id, $product_id, $quantity, $price, $delivery_option_id]);
    }   

    $pdo->commit();

    respond(true, ['order_id' => $order_id, 'customer_id' => $customer_id]);
    } catch (PDOException $error) {
        $pdo->rollBack();
    respond(false, ['error' => 'Order could not be processed. Please try again in a few minutes.'], 500);
}

