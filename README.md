# PHP Web Store

**An online shop front with sign-up, sign-in and a product management page.**

![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white) ![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?logo=bootstrap&logoColor=white) ![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?)

## Features

- Responsive pages with a light and dark mode toggle
- Registration and login with bcrypt password hashing
- Prepared statements for sign-up, sign-in and product creation
- Admin page to add, edit and delete products

## Run it

1. Serve the folder with PHP and MySQL, for example XAMPP.
2. Import `schema.sql`.
3. Check the connection settings in `db.php`.
4. Open `index.html`.

Product images are not included.

## Limitations

A learning project. The admin page and product endpoints have **no authentication**, and product text is not escaped, so do not expose it to the internet.
