#!/usr/bin/env bash
# Anuncia a versão no Discord (webhook), com o texto da versão no CHANGELOG.md.
# Uso: DISCORD_WEBHOOK=... discord.sh v1.2.3   (sem webhook: só mostra o que mandaria)
set -euo pipefail

TAG="${1:?tag da versão, ex.: v1.2.3}"
VERSION="${TAG#v}"
CF_URL="https://www.curseforge.com/projects/1834409"
GH_URL="https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/releases/tag/${TAG}"

# a seção "## vX.Y.Z" do changelog, até a próxima versão
NOTES="$(awk -v v="## v${VERSION}" '
  $0 == v { on = 1; next }
  /^## v/ { if (on) exit }
  on { print }
' CHANGELOG.md)"
[ -n "${NOTES//[[:space:]]/}" ] || NOTES="Veja as novidades no CurseForge."

# "### Título" vira "**Título**" (o Discord mostra melhor dentro do anúncio)
NOTES="$(printf '%s\n' "$NOTES" | sed -E 's/^###[[:space:]]+(.*)$/**\1**/' | sed -e '/./,$!d')"
# limite do Discord: 4096 caracteres no texto do anúncio
if [ "${#NOTES}" -gt 3700 ]; then NOTES="${NOTES:0:3700}"$'\n…'; fi
NOTES="${NOTES}"$'\n\n'"**Baixar:** [CurseForge](${CF_URL}) · [GitHub](${GH_URL})"

PAYLOAD="$(jq -n \
  --arg title "Magrão Community Addon ${TAG}" \
  --arg url "$CF_URL" \
  --arg desc "$NOTES" \
  '{
    username: "Magrão Community",
    embeds: [{
      title: $title,
      url: $url,
      description: $desc,
      color: 16744448,
      footer: { text: "WoW Forever 1.60.1 · Magrão Community" }
    }]
  }')"

if [ -z "${DISCORD_WEBHOOK:-}" ]; then
  echo "Sem DISCORD_WEBHOOK: anúncio não enviado. Seria:"
  echo "$PAYLOAD"
  exit 0
fi

curl -fsS -H "Content-Type: application/json" -d "$PAYLOAD" "$DISCORD_WEBHOOK" >/dev/null
echo "Anúncio enviado ao Discord."
