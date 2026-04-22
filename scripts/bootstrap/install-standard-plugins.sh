#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG_PATH="${1:-$ROOT_DIR/project.config.yaml}"
PLUGIN_ASSET_DIR="$ROOT_DIR/assets/plugins"

# shellcheck source=common.sh
source "$ROOT_DIR/scripts/bootstrap/common.sh"

starter_assert_config "$CONFIG_PATH"
starter_require_ddev

mapfile -t PUBLIC_PLUGINS < <(starter_yaml_read_list "$CONFIG_PATH" "plugins" "install")
mapfile -t PREMIUM_PLUGIN_ZIPS < <(starter_yaml_read_list "$CONFIG_PATH" "plugins" "manual_zip_required")
PARENT_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "parent_theme_slug")"

echo "Installing public plugins from wordpress.org ..."
for plugin in "${PUBLIC_PLUGINS[@]}"; do
  ddev wp plugin install "$plugin" || true
done

echo "Installing parent theme ..."
ddev wp theme install "$PARENT_THEME" || true

echo "Checking for premium plugin ZIPs in $PLUGIN_ASSET_DIR ..."
for zip_name in "${PREMIUM_PLUGIN_ZIPS[@]}"; do
  zip_file="$PLUGIN_ASSET_DIR/${zip_name}.zip"
  if [[ -f "$zip_file" ]]; then
    echo "Installing ${zip_name}.zip"
    ddev wp plugin install "$zip_file" || true
  else
    echo "Missing premium ZIP: ${zip_name}.zip"
  fi
done

echo
echo "Public plugin installation completed."
echo "Run scripts/bootstrap/apply-plugin-policy.sh next."
