# ROAM. An online bookstore 

## Overview

Online bookstore built using XAMPP. The frontend uses HTML, CSS and
JavaScript, providing layouts, styles and interactivity. The backend
runs on PHP, providing access and updates to a MariaDB database managed
through phpMyAdmin. The database has 6 tables: `products`, `categories`,
`customers`, `orders`, `order_items` and `delivery_options`. 

## Features

- 7 navigable sections: `index.php`, `category.php`, `product.php`,
  `login.php`, `register.php`, `checkout.php` and `my-orders.php`
- Purchasing flow simulated through JavaScript `localStorage`
- Registered and unregistered users can buy any of the available stock
- Cart item count updates when a new product is added; placing several
  copies of the same book does not increase the cart item quantity display
- Stock automatically decreases on each sale due to a database trigger

## Project structure

- Root — 13 PHP page files
- `/config` — database credentials (`database.php` and `credentials_example.php` → rename to `credentials.php`)
- `/data` — `cart.js` and `deliveryOptions.js`, contain the logic to manage products in the cart and take the delivery option data when an order is placed
- `/database` — `roam.sql`, full database dump to import via phpMyAdmin
- `/img` — product images, banners and icons
- `/scripts` — 9 JS files to handle interactivity and purchase logic
- `/styles` — 10 CSS files that configure layout, responsiveness and bestow an aesthetic touch

## Design notes

- **Guest checkout:** unregistered users can place orders. When they do,
  `orders.customer_id` is stored as `NULL` to represent that the order
  cannot be linked to any customer in the database.
- **Password hashing:** passwords are hashed with Argon2id following best
  practices. Hashing means the original password is never
  recoverable, only verifiable.
- **Cart simulation:** the purchasing process is mocked with
  `localStorage`. This is known to be unsafe and was chosen deliberately for educational
  purposes.

## Configuration

To try the project on your device, follow these steps:

1. Download and install XAMPP.
2. Download the repository, unzip it and save it in the folder where XAMPP
   is installed, inside the `htdocs` folder. The full route should look
   like `C:/xampp/htdocs/Roam` or `C:/Program Files/xampp/htdocs/Roam`,
   depending on your configuration.
3. Open the XAMPP application and start the **Apache** and **MySQL**
   services on the dashboard.
4. Type `http://localhost` in the browser of your choice. You should land
   on `http://localhost/dashboard/`.
5. Click **phpMyAdmin** on the top horizontal menu to access the database
   service.
6. Look for the **Import** option, select the `roam.sql` file in the
   downloaded project (at `/database`) and hit **Import**.
7. When the process is completed, you should see the `roam` database on
   the vertical menu.
8. Some test users are already available so you can try registered
   customer features. You are free to register new ones, but if you want
   to log in using one of their identities, their credentials are below.
   (These are demo credentials — a real deployment would never
   list passwords.)

| email                | password    |
|----------------------|-------------|
| sfroiz@mail.com      | secret123   |
| alovecase@mail.com   | computer123 |
| ahuxlee@mail.com     | brave123    |
| gorwells@mail.com    | brother123  |
| admin@mail.com       | admin123    |

9. Go to your XAMPP installation path (e.g. `C:/xampp/` or
   `C:/Program Files/xampp/`), open the `/phpMyAdmin` folder and edit
   `config.inc.php`.
10. Note the username and password at `$cfg['Servers'][$i]['user']` and
    `$cfg['Servers'][$i]['password']`, or modify them if you wish.
11. Open the project in the IDE of your choice and find
    `credentials_example.php` at `/config`.
12. Replace the values of the `username` and `password` variables with
    your credentials and rename the file to `credentials.php`.
13. Everything is set. Open a new browser tab, type
    `http://localhost/Roam/` and start exploring.