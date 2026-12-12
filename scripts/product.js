import { addToCart } from "../data/cart.js";

document.querySelectorAll('.js-add-to-cart').forEach((button) => {
    button.addEventListener('click', () => {
        const product = button.dataset;

        addToCart(product);
    });
});