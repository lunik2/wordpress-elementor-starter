#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG_PATH="${1:-$ROOT_DIR/project.config.yaml}"

# shellcheck source=common.sh
source "$ROOT_DIR/scripts/bootstrap/common.sh"

starter_assert_config "$CONFIG_PATH"
starter_require_ddev

CHILD_THEME="$(starter_yaml_read_child_key "$CONFIG_PATH" "theme" "child_theme_slug")"

if [[ -z "$CHILD_THEME" ]]; then
  echo "Missing child_theme_slug in $CONFIG_PATH." >&2
  exit 1
fi

if ddev wp theme is-installed "$CHILD_THEME" >/dev/null 2>&1; then
  echo "Child theme already available: $CHILD_THEME"
else
  echo "Child theme not installed inside WordPress yet: $CHILD_THEME"
  echo "Ensure the child theme exists in wp-content/themes before activation."
fi
