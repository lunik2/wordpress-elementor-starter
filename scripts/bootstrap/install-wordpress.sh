#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG_PATH="${1:-$ROOT_DIR/project.config.yaml}"

# shellcheck source=common.sh
source "$ROOT_DIR/scripts/bootstrap/common.sh"

starter_assert_config "$CONFIG_PATH"
starter_require_ddev

SITE_TITLE="$(starter_yaml_read "$CONFIG_PATH" "site_title")"
SITE_URL="$(starter_yaml_read "$CONFIG_PATH" "site_url")"
LOCALE="$(starter_yaml_read "$CONFIG_PATH" "locale")"
TIMEZONE="$(starter_yaml_read "$CONFIG_PATH" "timezone")"
ADMIN_USER="$(starter_yaml_read "$CONFIG_PATH" "admin_user")"
ADMIN_PASSWORD="$(starter_yaml_read "$CONFIG_PATH" "admin_password")"
ADMIN_EMAIL="$(starter_yaml_read "$CONFIG_PATH" "admin_email")"
PARENT_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "parent_theme_slug")"

if [[ -z "$SITE_TITLE" || -z "$SITE_URL" || -z "$LOCALE" || -z "$TIMEZONE" || -z "$ADMIN_USER" || -z "$ADMIN_PASSWORD" || -z "$ADMIN_EMAIL" ]]; then
  echo "Missing required values in $CONFIG_PATH." >&2
  exit 1
fi

if [[ ! -f "$ROOT_DIR/wp-load.php" ]]; then
  echo "Downloading WordPress core ..."
  ddev wp core download --locale="$LOCALE"
fi

if ! ddev wp core is-installed >/dev/null 2>&1; then
  echo "Installing WordPress ..."
  ddev wp core install \
    --url="$SITE_URL" \
    --title="$SITE_TITLE" \
    --admin_user="$ADMIN_USER" \
    --admin_password="$ADMIN_PASSWORD" \
    --admin_email="$ADMIN_EMAIL" \
    --skip-email
else
  echo "WordPress already installed, skipping core install."
fi

echo "Applying baseline WordPress configuration ..."
ddev wp language core install "$LOCALE" --activate || true
ddev wp option update blogname "$SITE_TITLE"
ddev wp option update home "$SITE_URL"
ddev wp option update siteurl "$SITE_URL"
ddev wp option update blog_public 0
ddev wp option update timezone_string "$TIMEZONE"
ddev wp option update permalink_structure '/%postname%/'
ddev wp rewrite flush --hard

if [[ -n "$PARENT_THEME" ]] && ddev wp theme is-installed "$PARENT_THEME" >/dev/null 2>&1; then
  ddev wp theme activate "$PARENT_THEME" || true
fi

echo "WordPress bootstrap completed."
