#!/usr/bin/env bash

set -euo pipefail

starter_require_ddev() {
  if ! command -v ddev >/dev/null 2>&1; then
    echo "ddev is not installed or not available in PATH." >&2
    exit 1
  fi
}

starter_assert_config() {
  local config_path="$1"

  if [[ ! -f "$config_path" ]]; then
    echo "Config file not found: $config_path" >&2
    echo "Copy project.config.example.yaml to project.config.yaml and adjust it first." >&2
    exit 1
  fi
}

starter_yaml_read() {
  local config_path="$1"
  local key="$2"

  awk -F': *' -v key="$key" '
    $1 == key {
      value = $2
      gsub(/^["'\'' ]+|["'\'' ]+$/, "", value)
      print value
    }
  ' "$config_path"
}

starter_yaml_read_child_key() {
  local config_path="$1"
  local section="$2"
  local key="$3"

  awk -F': *' -v section="$section" -v key="$key" '
    $1 == section { in_section = 1; next }
    in_section == 1 && $0 !~ /^  / { in_section = 0 }
    in_section == 1 && $1 ~ "  " key {
      value = $2
      gsub(/^["'\'' ]+|["'\'' ]+$/, "", value)
      print value
    }
  ' "$config_path"
}

starter_yaml_read_list() {
  local config_path="$1"
  local section="$2"
  local list_key="$3"

  awk -v section="$section" -v list_key="$list_key" '
    $0 ~ "^" section ":" { in_section = 1; next }
    in_section == 1 && $0 !~ /^  / { in_section = 0 }
    in_section == 1 && $0 ~ "^  " list_key ":" { in_list = 1; next }
    in_list == 1 && $0 !~ /^    - / { in_list = 0 }
    in_list == 1 {
      item = $0
      sub(/^    - /, "", item)
      gsub(/^["'\'' ]+|["'\'' ]+$/, "", item)
      print item
    }
  ' "$config_path"
}
