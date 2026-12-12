import dayjs from 'https://unpkg.com/supersimpledev@8.5.0/dayjs/esm/index.js';

function formatOrderDate() {
    document.querySelectorAll('.js-order-date').forEach((date) => {
        let formattedOrderDate = dayjs(date.innerHTML).format('YYYY-MM-DD');
        date.innerHTML = formattedOrderDate;
    });
}

function getOrderDates() {
    return document.querySelectorAll('.js-order-date');
}

function getDeliveryDays() {
    return document.querySelectorAll('.js-delivery-date');
}

function formatDeliveryDate() {
    const orderDates = getOrderDates();
    const deliveryDays = getDeliveryDays();
    
    deliveryDays.forEach((day, i) => {
        const days = parseInt(day.innerHTML, 10);
        const estimatedDeliveryDate = dayjs(orderDates[i].innerHTML).add(days, 'day');
        day.innerHTML = estimatedDeliveryDate.format('dddd, MMMM D');
    });
}

formatOrderDate();
formatDeliveryDate();