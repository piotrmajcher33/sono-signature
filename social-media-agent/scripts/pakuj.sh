#!/usr/bin/env bash
# Buduje dwie paczki w dist/:
#   heima-social-agent.plugin — wtyczka do Cowork / Claude Code (agent + skill)
#   social-agent.zip          — sam skill do wgrania w claude.ai (Ustawienia → Możliwości → Skille)
# Profile marek NIE trafiają do paczek: żyją na Dysku Google (folder
# „Agent social media – profile marek”) i agent czyta je stamtąd. Do paczek
# idzie tylko szablon i README z katalogu marki/.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/dist"
NAME="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["name"])' "$ROOT/.claude-plugin/plugin.json")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$DIST"
rm -f "$DIST/$NAME.plugin" "$DIST/social-agent.zip"

EXCL=()
for f in "$ROOT"/skills/social-agent/marki/*.md; do
  b="$(basename "$f")"
  case "$b" in _szablon.md|README.md) ;; *) EXCL+=("-x" "skills/social-agent/marki/$b" "-x" "social-agent/marki/$b");; esac
done

(cd "$ROOT" && zip -qr "$TMP/$NAME.plugin" .claude-plugin agents skills README.md -x '*.DS_Store' "${EXCL[@]}")
(cd "$ROOT/skills" && zip -qr "$TMP/social-agent.zip" social-agent -x '*.DS_Store' "${EXCL[@]}")

cp "$TMP/$NAME.plugin" "$TMP/social-agent.zip" "$DIST/"
echo "Gotowe:"
echo "  $DIST/$NAME.plugin (bez profili marek — są na Dysku)"
echo "  $DIST/social-agent.zip"
