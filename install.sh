#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"
target_root="$codex_home/pets"
backup_root="$target_root/.wangou520-backups/$(date +%Y%m%d-%H%M%S)"
pets=(ouhappy oupsyche ouxiaohua)

for pet in "${pets[@]}"; do
  src_dir="$script_dir/pets/$pet"
  manifest="$src_dir/pet.json"
  sheet="$src_dir/spritesheet.webp"

  if [[ ! -f "$manifest" ]]; then
    echo "Missing manifest: $manifest" >&2
    exit 1
  fi

  if [[ ! -f "$sheet" ]]; then
    echo "Missing spritesheet: $sheet" >&2
    exit 1
  fi
done

mkdir -p "$target_root"

for pet in "${pets[@]}"; do
  dest_dir="$target_root/$pet"

  if [[ -d "$dest_dir" ]]; then
    mkdir -p "$backup_root"
    mv "$dest_dir" "$backup_root/$pet"
    echo "Backed up existing $pet to $backup_root/$pet"
  fi

  mkdir -p "$dest_dir"
  cp "$script_dir/pets/$pet/pet.json" "$dest_dir/pet.json"
  cp "$script_dir/pets/$pet/spritesheet.webp" "$dest_dir/spritesheet.webp"
  echo "Installed $pet to $dest_dir"
done

echo
echo "Install complete."
echo "If ChatGPT or Codex Desktop was open, restart the app and refresh Pets."
