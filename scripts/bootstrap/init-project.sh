#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG_PATH="${1:-$ROOT_DIR/project.config.yaml}"

# shellcheck source=common.sh
source "$ROOT_DIR/scripts/bootstrap/common.sh"

starter_assert_config "$CONFIG_PATH"
starter_require_ddev

PROJECT_NAME="$(starter_yaml_read "$CONFIG_PATH" "project_name")"
SITE_TITLE="$(starter_yaml_read "$CONFIG_PATH" "site_title")"
SITE_URL="$(starter_yaml_read "$CONFIG_PATH" "site_url")"
ADMIN_USER="$(starter_yaml_read "$CONFIG_PATH" "admin_user")"
ADMIN_PASSWORD="$(starter_yaml_read "$CONFIG_PATH" "admin_password")"
ADMIN_EMAIL="$(starter_yaml_read "$CONFIG_PATH" "admin_email")"
PARENT_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "parent_theme_slug")"
CHILD_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "child_theme_slug")"

if [[ -z "$PROJECT_NAME" || -z "$SITE_TITLE" || -z "$SITE_URL" || -z "$ADMIN_USER" || -z "$ADMIN_PASSWORD" || -z "$ADMIN_EMAIL" ]]; then
  echo "Missing required values in $CONFIG_PATH." >&2
  exit 1
fi

CONFIG_FILE="$ROOT_DIR/.ddev/config.yaml"
TMP_FILE="$(mktemp)"

awk -v project_name="$PROJECT_NAME" '
  /^name:/ { print "name: " project_name; next }
  { print }
' "$CONFIG_FILE" > "$TMP_FILE"
mv "$TMP_FILE" "$CONFIG_FILE"

mkdir -p "$ROOT_DIR/assets/plugins" "$ROOT_DIR/assets/references" "$ROOT_DIR/assets/text" "$ROOT_DIR/assets/branding"

if [[ ! -f "$ROOT_DIR/briefing/project-brief.md" && -f "$ROOT_DIR/briefing/project-brief.template.md" ]]; then
  cp "$ROOT_DIR/briefing/project-brief.template.md" "$ROOT_DIR/briefing/project-brief.md"
fi

if [[ ! -f "$ROOT_DIR/briefing/sitemap.md" && -f "$ROOT_DIR/briefing/sitemap.template.md" ]]; then
  cp "$ROOT_DIR/briefing/sitemap.template.md" "$ROOT_DIR/briefing/sitemap.md"
fi

echo "Updated DDEV project name to: $PROJECT_NAME"
echo "Expected site title: $SITE_TITLE"
echo "Expected site URL:   $SITE_URL"
echo "Admin user:          $ADMIN_USER"
echo "Admin email:         $ADMIN_EMAIL"
echo "Admin password:      [configured]"
echo "Parent theme:        ${PARENT_THEME:-hello-elementor}"
echo "Child theme:         ${CHILD_THEME:-hello-elementor-child}"
echo
echo "Next steps:"
echo "1. ddev start"
echo "2. Run scripts/bootstrap/install-wordpress.sh"
echo "3. Run scripts/bootstrap/install-standard-plugins.sh"
echo "4. Run scripts/bootstrap/install-child-theme.sh"
echo "5. Run scripts/bootstrap/apply-plugin-policy.sh"
