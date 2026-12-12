import { getCart, removeFromCart, saveCart, updateCartProductUnits, updateCartDeliveryOption } from "../../data/cart.js";
import { deliveryOptions } from "../../data/deliveryOptions.js";
import dayjs from 'https://unpkg.com/supersimpledev@8.5.0/dayjs/esm/index.js';
import { calculatePaymentSummaryUnregistered, renderPaymentSummaryUnregistered } from "./paymentSummaryUnregistered.js";
import { calculatePaymentSummaryRegistered, renderPaymentSummaryRegistered } from "./paymentSummaryRegistered.js";

export function renderSummaryOrder() {
    let summaryDetailsHTML = '';

    const cart = getCart();

    if (cart.length === 0) {
        summaryDetailsHTML = 'No items in the basket';
    }
    else {
        cart.forEach((cartItem) => {
            summaryDetailsHTML += `
                <div class="cart-item-container">
                    <div class="cart-item-details-grid">
                        <a href="product.php?id=${cartItem.productId}"><img src="${cartItem.productImage}"></a>
                        <div class="cart-item-details">
                            <div class="product-name">${cartItem.productTitle}</div>
                            <div class="product-price">${cartItem.productPrice} EUR</div>
                            <div class="product-quantity">Quantity: ${cartItem.quantity}</div>
                            <select class="select-quantity js-select-quantity" data-product-id="${cartItem.productId}">
                                <option selected value="1">1</option>
                                <option value="2">2</option>
                                <option value="3">3</option>
                                <option value="4">4</option>
                                <option value="5">5</option>
                                <option value="6">6</option>
                                <option value="7">7</option>
                                <option value="8">8</option>
                                <option value="9">9</option>
                                <option value="10">10</option>
                            </select>
                            <button class="delete-button js-delete-button" data-product-id="${cartItem.productId}">Delete</button>
                        </div>
                        <div class="delivery-options js-delivery-options">
                            <div class="delivery-options-title">Choose a delivery option:</div>
                            ${manageDeliveryOptions(cartItem)}
                        </div>
                    </div>
                </div>
            `;
        });
    }

    function manageDeliveryOptions(cartItem) {
        let deliveryHTML = '';
        
        deliveryOptions.forEach((deliveryOption) => {
            const today = dayjs();
            let deliveryDate = today.add(deliveryOption.deliveryDays, 'day');
            let formattedDeliveryDate = dayjs(deliveryDate).format('dddd, MMMM D');

            const checked = deliveryOption.id === cartItem.deliveryOptionId ? 'checked' : '';

            deliveryHTML += `
                <div class="delivery-option js-delivery-option" data-product-id="${cartItem.productId}" data-delivery-option-id="${deliveryOption.id}">
                    <input type="radio" ${checked} name="delivery-option-${cartItem.productId}" value="${deliveryOption.id}">
                    <div class="delivery-option-date">${formattedDeliveryDate}</div>
                    <div class="delivery-option-price">${deliveryOption.price} EUR</div>
                </div>
            `;
        });

        saveCart(cart);

        return deliveryHTML;
    }
    
    document.querySelector('.js-order-summary').innerHTML = summaryDetailsHTML;

    bindDeleteButtons();
    bindQuantitySelects();
    bindDeliveryOptions();
}


function bindDeleteButtons() {
    document.querySelectorAll('.js-delete-button').forEach((button) => {
        button.addEventListener('click', () => {
            const productId = button.dataset.productId;
            removeFromCart(productId);

            renderSummaryOrder();
            renderPaymentSummaryUnregistered(calculatePaymentSummaryUnregistered(), '.js-payment-summary');
            renderPaymentSummaryRegistered(calculatePaymentSummaryRegistered(), '.js-payment-summary-registered');
        });
    });
}


function bindQuantitySelects() {
    document.querySelectorAll('.js-select-quantity').forEach((sel) => {
        sel.addEventListener('change', () => {
            const productId = sel.dataset.productId;
            updateCartProductUnits(productId, sel.value);

            renderSummaryOrder();
            renderPaymentSummaryUnregistered(calculatePaymentSummaryUnregistered(), '.js-payment-summary');
            renderPaymentSummaryRegistered(calculatePaymentSummaryRegistered(), '.js-payment-summary-registered');
        });
    });
}


function bindDeliveryOptions() {
    document.querySelectorAll('.js-delivery-option').forEach((option) => {
        option.addEventListener('click', () => {
            const productId = option.dataset.productId;
            const deliveryOptionId = option.dataset.deliveryOptionId;
            updateCartDeliveryOption(productId, deliveryOptionId);

            renderSummaryOrder();
            renderPaymentSummaryUnregistered(calculatePaymentSummaryUnregistered(), '.js-payment-summary');
            renderPaymentSummaryRegistered(calculatePaymentSummaryRegistered(), '.js-payment-summary-registered');
        });
    });
}