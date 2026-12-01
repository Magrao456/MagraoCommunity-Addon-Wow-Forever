#!/usr/bin/env python3
"""Anuncia a versão no Discord com o texto dela no CHANGELOG.md.

Uso: discord.py v1.2.3
Canais (webhooks, um segredo do GitHub para cada; os que faltarem são pulados):
  DISCORD_WEBHOOK_ATUALIZACOES  canal "atualizações do addon" (só o bot escreve)
  DISCORD_WEBHOOK               outro canal, opcional
Sem nenhum webhook (ou com SIMULAR=1), só mostra o que mandaria.
"""
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request

CF = "https://www.curseforge.com/projects/1834409"
REPO = "https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever"
DISCORD = "https://discord.gg/BwWEpDnJC7"
BANNER = "https://raw.githubusercontent.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/main/.github/banner.jpg"
COLOR = 0xFF8000
MAX = 3800  # o Discord aceita 4096 por texto; sobra para não cortar

# o console do Windows e o log do GitHub: acento sem quebrar
if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")


def size(text):
    # o Discord conta em UTF-16: emoji vale dois
    return len(text.encode("utf-16-le")) // 2


def section(tag):
    """Texto da seção '## vX.Y.Z', até a próxima versão."""
    with open("CHANGELOG.md", encoding="utf-8") as f:
        text = f.read()
    m = re.search(r"^## " + re.escape(tag) + r"[ \t]*\n(.*?)(?=^## v|\Z)", text, re.M | re.S)
    return m.group(1).strip() if m else ""


def chunks(notes):
    """Divide sem cortar frase: as novidades saem inteiras, em quantas mensagens precisar."""
    lines = []
    for line in re.sub(r"^###\s+(.+)$", r"**\1**", notes, flags=re.M).split("\n"):
        while size(line) > MAX:  # uma linha só maior que o limite
            cut = line.rfind(" ", 0, MAX // 2)
            cut = cut if cut > 0 else MAX // 2
            lines.append(line[:cut])
            line = line[cut:].lstrip()
        lines.append(line)
    out, cur = [], ""
    for line in lines:
        new = cur + "\n" + line if cur else line
        if size(new) > MAX:
            # título de grupo não fica sozinho no fim de uma mensagem
            head = re.search(r"\n*(\*\*[^*\n]+\*\*)\n*\Z", cur)
            if head and head.start() > 0:
                out.append(cur[: head.start()].strip())
                cur = head.group(1) + "\n" + line
            else:
                out.append(cur.strip())
                cur = line
        else:
            cur = new
    if cur.strip():
        out.append(cur.strip())
    return out


def messages(tag, notes):
    parts = chunks(notes)
    out = []
    for i, text in enumerate(parts):
        embed = {"description": text, "color": COLOR}
        if i == 0:
            embed["title"] = f"Magrão Community Addon {tag}"
            embed["url"] = CF
            embed["author"] = {"name": "Nova atualização do addon"}
        if i == len(parts) - 1:
            embed["fields"] = [
                {"name": "Baixar ou atualizar", "value": f"[CurseForge]({CF})", "inline": True},
                {"name": "GitHub", "value": f"[{tag}]({REPO}/releases/tag/{tag})", "inline": True},
                {"name": "Dúvidas e sugestões", "value": f"[Discord da comunidade]({DISCORD})", "inline": True},
            ]
            embed["image"] = {"url": BANNER}
            embed["footer"] = {"text": "WoW Forever 1.60.1 · Magrão Community · grátis"}
        # ninguém é marcado, mesmo que o texto tenha @everyone
        out.append({"username": "Magrão Community", "allowed_mentions": {"parse": []}, "embeds": [embed]})
    return out


def post(hook, payload):
    url = hook + ("&" if "?" in hook else "?") + "wait=true"
    data = json.dumps(payload).encode()
    for _ in range(5):
        req = urllib.request.Request(url, data, {"Content-Type": "application/json", "User-Agent": "DiscordBot (addon-release, 1.0)"})
        try:
            with urllib.request.urlopen(req, timeout=30):
                return
        except urllib.error.HTTPError as e:
            if e.code != 429:  # nunca mostra o endereço: ele é secreto
                raise RuntimeError(f"o Discord recusou (código {e.code})") from None
            time.sleep(min(30, float(e.headers.get("Retry-After") or 2)) + 0.5)
        except urllib.error.URLError:
            raise RuntimeError("sem conexão com o Discord") from None
    raise RuntimeError("o Discord pediu para esperar demais")


def main():
    tag = sys.argv[1] if len(sys.argv) > 1 else ""
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        sys.exit("uso: discord.py v1.2.3")
    notes = section(tag)
    if not notes:
        sys.exit(f"o CHANGELOG.md não tem a seção {tag}")
    msgs = messages(tag, notes)
    # o mesmo canal nos dois segredos recebe uma vez só
    hooks = {}
    for name in ("DISCORD_WEBHOOK_ATUALIZACOES", "DISCORD_WEBHOOK"):
        hook = os.environ.get(name, "").strip()
        if hook and hook not in hooks.values():
            hooks[name] = hook
    if not hooks or os.environ.get("SIMULAR"):
        print("Simulação:" if hooks else "Sem webhook: anúncio não enviado. Seria:")
        print(json.dumps(msgs, ensure_ascii=False, indent=2))
        # sem webhook não é erro: quem anuncia é o bot da guild, que lê as Releases
        return
    bad = False
    for name, hook in hooks.items():
        try:
            for m in msgs:
                post(hook, m)
            print(f"{name}: anúncio enviado ({len(msgs)} mensagem(ns)).")
        except (RuntimeError, ValueError) as e:
            bad = True
            print(f"::error::{name}: {e if isinstance(e, RuntimeError) else 'endereço do webhook inválido'}")
    if bad:
        sys.exit(1)


if __name__ == "__main__":
    main()
