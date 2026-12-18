#!/usr/bin/env bash
set -euo pipefail

repo_root=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
install_root=${TFG_SKILLS_HOME:-${CODEX_HOME:+$CODEX_HOME/skills}}
install_root=${install_root:-$HOME/.agents/skills}
mkdir -p "$install_root"

for skill_dir in "$repo_root"/skills/*; do
  [ -d "$skill_dir" ] || continue
  name=$(basename "$skill_dir")
  target="$install_root/tfg-$name"
  if [ -e "$target" ] || [ -L "$target" ]; then
    if [ "$(readlink "$target" 2>/dev/null || true)" != "$skill_dir" ]; then
      printf 'refusing to replace existing path %s\n' "$target" >&2
      exit 1
    fi
  else
    ln -s "$skill_dir" "$target"
  fi
  printf 'installed %s -> %s\n' "$name" "$target"
done
