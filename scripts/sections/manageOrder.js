export function manageOrder() {
    document.body.addEventListener('click', async (e) => {
        const btn = e.target.closest('.js-place-order');
        if (!btn) return;

        const summary = JSON.parse(localStorage.getItem('orderSummary'));

        if (!summary) {
            alert('Your cart is empty!');
            return;
        }

        const response = await fetch('place-order.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(summary)
        });

        const result = await response.json();

        if (result.success) {
            localStorage.removeItem('orderSummary');
            localStorage.removeItem('cart');
            window.location.href = `order-confirmation.php?id=${result.order_id}&customer_id=${result.customer_id}`;
        } else {
            window.location.href = 'checkout.php';
            alert(result.error || 'Something went wrong placing your order.');
        }
    });
}   