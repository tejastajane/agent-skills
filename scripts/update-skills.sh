#!/usr/bin/env bash
set -euo pipefail

# Re-sync all upstream skills into this repository.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Cloning upstream repositories..."
git clone --depth 1 https://github.com/obra/superpowers.git "$TMP_DIR/superpowers"
git clone --depth 1 https://github.com/mattpocock/skills.git "$TMP_DIR/mattpocock"
git clone --depth 1 https://github.com/anthropics/skills.git "$TMP_DIR/anthropics"
git clone --depth 1 https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git "$TMP_DIR/ui-ux-pro-max"

echo "Refreshing skills directories..."
rm -rf "$REPO_ROOT/skills/superpowers" "$REPO_ROOT/skills/mattpocock" "$REPO_ROOT/skills/anthropics" "$REPO_ROOT/skills/ui-ux-pro-max"

mkdir -p \
  "$REPO_ROOT/skills/superpowers" \
  "$REPO_ROOT/skills/mattpocock/engineering" \
  "$REPO_ROOT/skills/mattpocock/in-progress" \
  "$REPO_ROOT/skills/mattpocock/misc" \
  "$REPO_ROOT/skills/mattpocock/productivity" \
  "$REPO_ROOT/skills/anthropics" \
  "$REPO_ROOT/skills/ui-ux-pro-max"

cp -a "$TMP_DIR/superpowers/skills/." "$REPO_ROOT/skills/superpowers/"

cp -a "$TMP_DIR/mattpocock/skills/engineering/." "$REPO_ROOT/skills/mattpocock/engineering/"
cp -a "$TMP_DIR/mattpocock/skills/in-progress/." "$REPO_ROOT/skills/mattpocock/in-progress/"
cp -a "$TMP_DIR/mattpocock/skills/misc/." "$REPO_ROOT/skills/mattpocock/misc/"
cp -a "$TMP_DIR/mattpocock/skills/productivity/." "$REPO_ROOT/skills/mattpocock/productivity/"

cp -a "$TMP_DIR/anthropics/skills/." "$REPO_ROOT/skills/anthropics/"
cp -a "$TMP_DIR/ui-ux-pro-max/.claude/skills/." "$REPO_ROOT/skills/ui-ux-pro-max/"

for r in superpowers mattpocock anthropics ui-ux-pro-max; do
  for lf in LICENSE LICENSE.md LICENSE.txt; do
    if [ -f "$TMP_DIR/$r/$lf" ]; then
      cp "$TMP_DIR/$r/$lf" "$REPO_ROOT/skills/$r/LICENSE"
      break
    fi
  done
  echo "Synced $r @ $(git -C "$TMP_DIR/$r" rev-parse --short HEAD)"
done

echo "Done. Total SKILL.md files: $(find "$REPO_ROOT/skills" -name 'SKILL.md' | wc -l)"
