import { getCart } from "../../data/cart.js";
import { getDeliveryOption } from "../../data/deliveryOptions.js";

export function calculatePaymentSummaryRegistered() {
    const container = document.querySelector('.js-payment-summary-registered');
    if (!container) return;

    const customerId = container.dataset.customerId;
    
    let totalItems = 0;
    let shippingCost = 0;
    let totalBeforeTaxesandShipping = 0;

    const cart = getCart();

    cart.forEach((cartItem) => {
        totalItems += Number(cartItem.quantity);
        totalBeforeTaxesandShipping += Number(cartItem.productPrice) * Number(cartItem.quantity);
        let deliveryOption = getDeliveryOption(cartItem.deliveryOptionId);
        shippingCost += deliveryOption.price;
    });


    const totalBeforeTaxes = totalBeforeTaxesandShipping + shippingCost;
    const tax = totalBeforeTaxes * 0.1;
    const membershipDiscount = totalBeforeTaxes * 0.05; 
    const total = totalBeforeTaxes + tax - membershipDiscount;

    const summary = {
        cart,
        customerId,
        totalItems, 
        totalBeforeTaxesandShipping, 
        shippingCost, 
        totalBeforeTaxes,
        tax, 
        membershipDiscount,
        total
    }

    localStorage.setItem('orderSummary', JSON.stringify(summary));

    return summary;
}

export function renderPaymentSummaryRegistered(summary, containerSelector) {
    const cart = getCart();

    if (cart.length === 0) {
        document.querySelector('.payment-grid').innerHTML = '';
        return;
    }

    const container = document.querySelector(containerSelector);
    if (!container) return;

    const paymentSummaryHTML = `
        <div class="payment-summary-title">Order Summary</div>
        <div class="payment-summary-row">
            <div>Items (${summary.totalItems}): </div>
            <div class="payment-summary-money">${summary.totalBeforeTaxesandShipping.toFixed(2)} EUR</div>
        </div>
        <div class="payment-summary-row">
            <div>Shipping & handling: </div>
            <div class="payment-summary-money">${summary.shippingCost.toFixed(2)} EUR</div>
        </div>
        <div class="payment-summary-row">
            <div>Total before tax:</div>
            <div class="payment-summary-money">${summary.totalBeforeTaxes.toFixed(2)} EUR</div>
        </div>
        <div class="payment-summary-row">
            <div>Estimated tax (10%):</div>
            <div class="payment-summary-money">${summary.tax.toFixed(2)} EUR</div>
        </div>
        <div class="payment-summary-row">
            <div>Membership discount (5%):</div>
            <div class="payment-summary-money">${summary.membershipDiscount.toFixed(2)} EUR</div>
        </div>
        <div class="payment-summary-row">
            <div>Order total:</div>
            <div class="payment-summary-money">${summary.total.toFixed(2)} EUR</div>
        </div>
    `;

    document.querySelector(containerSelector).innerHTML = paymentSummaryHTML;
}