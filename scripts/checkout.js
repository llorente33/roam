import { renderSummaryOrder } from "./sections/cartSummary.js";
import { calculatePaymentSummaryUnregistered, renderPaymentSummaryUnregistered } from "./sections/paymentSummaryUnregistered.js";
import { calculatePaymentSummaryRegistered, renderPaymentSummaryRegistered } from "./sections/paymentSummaryRegistered.js";
import { manageOrder } from "./sections/manageOrder.js";


if (document.querySelector('.js-order-summary')) {
    renderSummaryOrder();
}

if (document.querySelector('.js-payment-summary')) {
    renderPaymentSummaryUnregistered(calculatePaymentSummaryUnregistered(), '.js-payment-summary');
}

if (document.querySelector('.js-payment-summary-registered')) {
    renderPaymentSummaryRegistered(calculatePaymentSummaryRegistered(), '.js-payment-summary-registered');
}


manageOrder();




