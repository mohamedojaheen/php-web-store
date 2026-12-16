# PHP Web Store

**A shop front with accounts and a product management page, built with PHP, MySQL and Bootstrap.**

![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white) ![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?logo=bootstrap&logoColor=white) ![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E)

## Pages

| Page | Purpose |
|---|---|
| `index.html` | Home |
| `products.html` | Catalogue |
| `Signup.html`, `login.html` | Accounts |
| `Adminpage.html` | Add, edit and delete products |
| `dashboard.html` | Dashboard |
| `aboutus.html`, `contanctus.html` | Information and contact |

## Back end

| Script | Method | Action |
|---|---|---|
| `signup.php` | POST | Create a user with a bcrypt hash |
| `login.php` | POST | Verify and start a session |
| `create_products.php` | POST | Insert a product |
| `read_products.php` | GET | List products |
| `update_product.php` | POST | Change a product |
| `delete_product.php` | POST | Remove a product |

```mermaid
flowchart LR
    B[Browser<br/>Bootstrap and fetch] --> P[PHP scripts] --> D[(MySQL<br/>users, products)]
```

## Database

`schema.sql` creates:

- `users(id, username, email, password)` with a unique email
- `products(id, name, description, price, image)`

## Run it

1. Install a PHP and MySQL stack such as XAMPP.
2. Copy this folder into the web root.
3. Import `schema.sql`.
4. Check the connection settings in `db.php`.
5. Open `index.html` through the server.

Product images are not included.

## Features worth noting

- Responsive layout with a remembered light and dark theme
- Passwords hashed with `password_hash`
- Prepared statements for sign-up, sign-in and product creation

## Limitations

A learning project. **Do not expose it to the internet**:

- The admin page and product endpoints have no authentication.
- Product text is not escaped, so it allows stored cross-site scripting.
- No CSRF protection.

These are the first things to fix.
