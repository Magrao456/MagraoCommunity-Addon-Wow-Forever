#!/usr/bin/env bash
# Prepara as notas da versão (o que o CurseForge, a Release do GitHub e o
# Discord mostram): deixa no CHANGELOG.md SÓ a seção da versão publicada.
# Se o CHANGELOG não tiver a seção, monta sozinho com os commits desde a
# versão anterior, para as notas nunca saírem vazias.
# Roda só na cópia do GitHub Actions (não muda o repositório).
# Uso: notas.sh v1.2.3
set -euo pipefail

TAG="${1:?tag da versão, ex.: v1.2.3}"
VERSION="${TAG#v}"

NOTES="$(awk -v v="## v${VERSION}" '
  $0 == v { on = 1; next }
  /^## v/ { if (on) exit }
  on { print }
' CHANGELOG.md)"

if [ -z "${NOTES//[[:space:]]/}" ]; then
  # sem seção: as mensagens dos commits desde a versão anterior
  PREV="$(git describe --tags --abbrev=0 "${TAG}^" 2>/dev/null || true)"
  RANGE="${PREV:+${PREV}..}${TAG}"
  NOTES="### Novidades"$'\n'"$(git log --no-merges --pretty='- %s' "$RANGE" | grep -vE '^- v?[0-9]+\.[0-9]+\.[0-9]+$' | awk '!seen[$0]++')"
  echo "CHANGELOG.md sem a seção ${TAG}: notas montadas pelos commits."
fi

{
  echo "# Magrão Community Addon ${TAG}"
  echo
  echo "## ${TAG}"
  echo
  printf '%s\n' "$NOTES" | sed -e '/./,$!d'
} > CHANGELOG.md

echo "Notas de ${TAG}:"
cat CHANGELOG.md
