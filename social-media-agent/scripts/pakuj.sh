#!/usr/bin/env bash
# Buduje dwie paczki w dist/:
#   heima-social-agent.plugin — wtyczka do Cowork / Claude Code (agent + skill + profile marek)
#   social-agent.zip          — sam skill do wgrania w claude.ai (Ustawienia → Możliwości → Skille)
# Profile marek z katalogu marki/ trafiają do paczek, choć nie ma ich w gicie.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/dist"
NAME="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["name"])' "$ROOT/.claude-plugin/plugin.json")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$DIST"
rm -f "$DIST/$NAME.plugin" "$DIST/social-agent.zip"

profile_count=$(find "$ROOT/skills/social-agent/marki" -maxdepth 1 -name '*.md' ! -name '_*' ! -name 'README.md' | wc -l)
if [ "$profile_count" -eq 0 ]; then
  echo "Uwaga: brak profili marek w skills/social-agent/marki/ — paczka będzie zawierać tylko szablon." >&2
fi

(cd "$ROOT" && zip -qr "$TMP/$NAME.plugin" .claude-plugin agents skills README.md -x '*.DS_Store')
(cd "$ROOT/skills" && zip -qr "$TMP/social-agent.zip" social-agent -x '*.DS_Store')

cp "$TMP/$NAME.plugin" "$TMP/social-agent.zip" "$DIST/"
echo "Gotowe:"
echo "  $DIST/$NAME.plugin ($profile_count profili marek)"
echo "  $DIST/social-agent.zip"
