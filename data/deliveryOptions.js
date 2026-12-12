export const deliveryOptions = [{
    id: '1',
    deliveryDays: 7,
    price: 0.00
}, {
    id: '2', 
    deliveryDays: 4,
    price: 3.99
}, {   
    id: '3', 
    deliveryDays: 1, 
    price: 9.99
}]


export function getDeliveryOption(deliveryOptionId) {
    let newDeliveryOption;

    deliveryOptions.forEach((option) => {
        if (option.id === deliveryOptionId) {
            newDeliveryOption = option;
        }
    });
    return newDeliveryOption || deliveryOptions[0];
}
