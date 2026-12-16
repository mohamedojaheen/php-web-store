#!/usr/bin/env bash
# End-to-end check of accounts and admin-only product changes.
# Needs: PHP on 127.0.0.1:8000 serving this folder, and the schema loaded.
set -euo pipefail
base=http://127.0.0.1:8000
jar=$(mktemp)
sql() { mysql -h 127.0.0.1 -uroot -p"$DB_PASSWORD" -N -e "$1" webproject; }
expect() { [[ "$2" == *"$1"* ]] || { echo "FAIL $3: $2"; exit 1; }; echo "PASS $3"; }
status() { curl -s -o /dev/null -w '%{http_code}' -b "$jar" "$@"; }
login() { curl -s -c "$jar" -b "$jar" -d email=tester@example.com --data-urlencode password="$1" $base/login.php; }
product=(-d name=Lamp -d description=Desk -d price=9.50 -d image=lamp.jpg)

expect 403 "$(status "${product[@]}" $base/create_products.php)" "anonymous cannot create"
expect 403 "$(status -d id=1 $base/delete_product.php)" "anonymous cannot delete"
curl -s -d username=tester -d email=tester@example.com -d password=test-only-password $base/signup.php >/dev/null
expect "Invalid email or password" "$(login wrong)" "wrong password is refused"
login test-only-password >/dev/null
expect 403 "$(status "${product[@]}" $base/create_products.php)" "ordinary user cannot create"

sql "UPDATE users SET is_admin = 1"
login test-only-password >/dev/null
expect success "$(curl -s -b "$jar" "${product[@]}" $base/create_products.php)" "admin can create"
expect Lamp "$(curl -s $base/read_products.php)" "product is listed"
id=$(sql "SELECT id FROM products LIMIT 1")
expect success "$(curl -s -b "$jar" -d id="$id" "${product[@]}" $base/update_product.php)" "admin can update"
expect success "$(curl -s -b "$jar" -d id="$id" $base/delete_product.php)" "admin can delete"
echo "All web checks passed"
