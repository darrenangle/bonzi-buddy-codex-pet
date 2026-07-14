#!/bin/sh
set -eu

repo_dir=$(cd "$(dirname "$0")" && pwd)
pet_dir="${CODEX_HOME:-$HOME/.codex}/pets/bonzi"

mkdir -p "$pet_dir"
cp "$repo_dir/pet.json" "$repo_dir/spritesheet.webp" "$pet_dir/"

echo "installed bonzi to $pet_dir"
echo "refresh settings > pets, select bonzi, then run /pet"
