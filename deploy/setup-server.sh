#!/usr/bin/env bash
# Jednokratna priprema Hetzner servera (Ubuntu/Debian). Pokreni kao root:
#   bash setup-server.sh arhitektura.tvojdomen.rs "ssh-ed25519 AAAA... github-deploy"
# Drugi argument je JAVNI deo deploy ključa (vidi deploy/README.md).
set -euo pipefail

DOMAIN="${1:?Prvi argument: domen, npr. arhitektura.tvojdomen.rs}"
PUBKEY="${2:?Drugi argument: javni SSH ključ za GitHub deploy}"
DIR=/var/www/arhitektura
USER_NAME=arhitektura   # poseban korisnik bez sudo prava; sme samo da piše u $DIR

apt-get update -y
apt-get install -y nginx rsync certbot python3-certbot-nginx

# Korisnik koji sme samo da piše u folder sajta
id "$USER_NAME" >/dev/null 2>&1 || adduser --disabled-password --gecos "" "$USER_NAME"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$DIR"
install -d -m 700 -o "$USER_NAME" -g "$USER_NAME" "/home/$USER_NAME/.ssh"
AUTH="/home/$USER_NAME/.ssh/authorized_keys"
touch "$AUTH"
grep -qF "$PUBKEY" "$AUTH" || echo "$PUBKEY" >> "$AUTH"
chown "$USER_NAME:$USER_NAME" "$AUTH" && chmod 600 "$AUTH"

# nginx
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
sed "s/DOMEN/$DOMAIN/" "$SCRIPT_DIR/nginx-arhitektura.conf" > /etc/nginx/sites-available/arhitektura
ln -sf /etc/nginx/sites-available/arhitektura /etc/nginx/sites-enabled/arhitektura
nginx -t && systemctl reload nginx

# Firewall, ako je ufw uključen
if command -v ufw >/dev/null && ufw status | grep -q active; then ufw allow 'Nginx Full'; fi

echo
echo "Gotovo. Kad DNS za $DOMAIN pokazuje na ovaj server, uključi HTTPS:"
echo "  certbot --nginx -d $DOMAIN"
