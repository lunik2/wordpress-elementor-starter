#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG_PATH="${1:-$ROOT_DIR/project.config.yaml}"

# shellcheck source=common.sh
source "$ROOT_DIR/scripts/bootstrap/common.sh"

starter_assert_config "$CONFIG_PATH"
starter_require_ddev

mapfile -t ACTIVATE_PLUGINS < <(starter_yaml_read_list "$CONFIG_PATH" "plugins" "activate")
mapfile -t INSTALL_ONLY_PLUGINS < <(starter_yaml_read_list "$CONFIG_PATH" "plugins" "install_only")
CHILD_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "child_theme_slug")"
PARENT_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "parent_theme_slug")"

echo "Activating standard plugins ..."
for plugin in "${ACTIVATE_PLUGINS[@]}"; do
  if ddev wp plugin is-installed "$plugin" >/dev/null 2>&1; then
    ddev wp plugin activate "$plugin" || true
  else
    echo "Plugin not installed, skipped activation: $plugin"
  fi
done

echo "Ensuring install-only plugins are not active ..."
for plugin in "${INSTALL_ONLY_PLUGINS[@]}"; do
  if ddev wp plugin is-active "$plugin" >/dev/null 2>&1; then
    ddev wp plugin deactivate "$plugin" || true
  fi
done

echo "Activating theme ..."
if ddev wp theme is-installed "$CHILD_THEME" >/dev/null 2>&1; then
  ddev wp theme activate "$CHILD_THEME"
elif ddev wp theme is-installed "$PARENT_THEME" >/dev/null 2>&1; then
  ddev wp theme activate "$PARENT_THEME"
else
  echo "Neither child theme nor parent theme is installed."
fi

echo "Applying baseline WordPress options ..."
ddev wp option update blog_public 0
ddev wp rewrite structure '/%postname%/' --hard
ddev wp rewrite flush --hard

echo "Plugin policy applied."
