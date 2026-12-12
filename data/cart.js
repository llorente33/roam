export let cart = [];

export function getCart() {
    return JSON.parse(localStorage.getItem('cart')) || [];
}

export function saveCart(cart) {
    localStorage.setItem('cart', JSON.stringify(cart));
}


export function addToCart(product) {
    let matchingItem;

    cart.forEach((item) => {
        if (product.productId === item.productId) {
            matchingItem = item;
        }
    });

    if (matchingItem) {
        matchingItem.quantity = Number(matchingItem.quantity) + Number(1);
    } else {
        cart.push({
        productId: product.productId,
        productTitle: product.productTitle,
        productPrice: product.productPrice,
        productImage: product.productImage,
        quantity: 1, 
        deliveryOptionId: 1
        });
    }

    saveCart(cart);
    updateCartCount();
}


export function updateCartCount() {
    let cart = getCart();
    
    document.querySelector('.js-cart-quantity').innerHTML = cart.length;
}

export function updateCartProductUnits(matchingItem, productUnits) {
    let cart = getCart();

    cart.forEach((cartItem) => {
        if (cartItem.productId === matchingItem) {
            cartItem.quantity = productUnits;
        }
    });

    saveCart(cart);
    updateCartCount();
}


export function removeFromCart(matchingItem) {
    let cart = getCart();

    for (let i = 0; i < cart.length; i++) {
        if (cart[i].productId === matchingItem) {
            cart.splice(i, 1);
        }
    }

    saveCart(cart);
    updateCartCount();
}


function loadCart() {
    cart = getCart();
    updateCartCount();
}

export function updateCartDeliveryOption(matchingId, deliveryOptionId) {
    let cart = getCart();
    cart.forEach((cartItem) => {
        if (cartItem.productId === matchingId) {
            cartItem.deliveryOptionId = deliveryOptionId;
        }
    });

    saveCart(cart);
}

document.addEventListener('DOMContentLoaded', loadCart);

