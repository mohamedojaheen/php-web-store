# PHP Web Store

**A shop front with accounts and a product management page, built with PHP, MySQL and Bootstrap.**

[![Tests](https://github.com/mohamedojaheen/php-web-store/actions/workflows/ci.yml/badge.svg)](https://github.com/mohamedojaheen/php-web-store/actions/workflows/ci.yml) ![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white) ![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?logo=bootstrap&logoColor=white) ![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E)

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
| `create_products.php` | POST | Insert a product (admin) |
| `read_products.php` | GET | List products |
| `update_product.php` | POST | Change a product (admin) |
| `delete_product.php` | POST | Remove a product (admin) |
| `auth.php` | included | Session settings and the admin check |

```mermaid
flowchart LR
    B[Browser<br/>Bootstrap and fetch] --> P[PHP scripts] --> D[(MySQL<br/>users, products)]
```

## Database

`schema.sql` creates:

- `users(id, username, email, password, is_admin)` with a unique email
- `products(id, name, description, price, image)`

## Run it

1. Install a PHP and MySQL stack such as XAMPP.
2. Copy this folder into the web root.
3. Import `schema.sql`.
4. Check the connection settings in `db.php`, or set `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`.
5. Open `index.html` through the server and sign up.
6. Make yourself an admin: `UPDATE users SET is_admin = 1 WHERE email = 'you@example.com';`

Product images are not included.

## Security

- Passwords hashed with `password_hash`, and a fresh session id at sign-in
- Creating, editing and deleting products requires an admin session
- Session cookies are `HttpOnly` and `SameSite=Strict`, which blocks cross-site requests
- Product text is escaped before it reaches the page, closing stored cross-site scripting
- Sign-in errors do not reveal whether an email is registered

## Tests

`tests/smoke.sh` signs up, signs in and tries every product change as an anonymous visitor, an ordinary user and an admin. GitHub Actions runs it against a real MySQL server on every push.

## Limitations

A learning project. Before exposing it to the internet, add HTTPS, rate limits on sign-in, CSRF tokens in addition to the cookie setting, and server-side validation of prices and image addresses.
