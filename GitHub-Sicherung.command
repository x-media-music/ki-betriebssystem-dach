#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# GitHub-Sicherung — sichert Hub, Dach und x-media-Klammer auf GitHub
# Angelegt 02.12.2026. Laeuft NUR nativ auf dem Mac (Terminal).
#  - loescht keine Arbeitsdateien, ueberschreibt nichts auf GitHub (kein --force)
#  - bricht pro Ordner ab, wenn ein echter Schluessel auftauchen wuerde
#  - meldet das Ergebnis IMMER per Mitteilung, auch bei Erfolg
# Aufruf:  bash ~/Documents/Claude/Projects/_dach/GitHub-Sicherung.command
# ═══════════════════════════════════════════════════════════════
BASE="$HOME/Documents/Claude/Projects"
REPOS=("business_hub_Dirk_STARTER" "_dach" "x-media")
LOG="$BASE/business_hub_Dirk_STARTER/logs/github_sicherung.log"
DATUM=$(date '+%Y-%m-%d %H:%M')
FEHLER=0
BERICHT=""

melde() { osascript -e "display notification \"$1\" with title \"GitHub-Sicherung\" sound name \"Glass\"" >/dev/null 2>&1; }

pruefe_geheimnisse() {
  # Liest die vorgemerkten Aenderungen und sucht echte Schluessel.
  git diff --cached -U0 --no-color | python3 -c '
import sys, re, base64, json
treffer = 0
muster = re.compile(r"(sk-ant-[A-Za-z0-9]|ghp_[A-Za-z0-9]{20}|xkeysib-[a-z0-9]|-----BEGIN [A-Z ]*PRIVATE KEY|AKIA[0-9A-Z]{16})")
for zeile in open(0, encoding="utf-8", errors="replace"):
    if not zeile.startswith("+") or zeile.startswith("+++"):
        continue
    if muster.search(zeile):
        treffer += 1
    for t in re.findall(r"eyJ[A-Za-z0-9_-]+\.([A-Za-z0-9_-]+)\.", zeile):
        try:
            nutz = json.loads(base64.urlsafe_b64decode(t + "=" * (-len(t) % 4)))
            if nutz.get("role") == "service_role":
                treffer += 1
        except Exception:
            pass
sys.exit(3 if treffer else 0)
'
}

for r in "${REPOS[@]}"; do
  cd "$BASE/$r" 2>/dev/null || { BERICHT+="$r: Ordner nicht gefunden"$'\n'; FEHLER=1; continue; }

  # Alte Sperrdatei (z. B. aus einer Cloud-Sitzung) entfernen — nur wenn kein Git laeuft
  # und sie aelter als 10 Minuten ist. Sie blockiert sonst jede Sicherung.
  if [ -f .git/index.lock ] && ! pgrep -x git >/dev/null && [ -n "$(find .git/index.lock -mmin +10)" ]; then
    rm -f .git/index.lock && BERICHT+="$r: alte Sperrdatei entfernt"$'\n'
  fi

  # Verweise auf eingebettete Repos entfernen, die inzwischen ausgeschlossen sind
  # (nur aus der Git-Liste — die Ordner selbst bleiben unberuehrt)
  git ls-files -s | awk '$1=="160000"{print $4}' | while read -r p; do
    git check-ignore -q --no-index "$p" && git rm --cached -q "$p"
  done

  git add -A
  pruefe_geheimnisse; PRUEF=$?
  if [ $PRUEF -ne 0 ]; then
    git reset -q
    if [ $PRUEF -eq 3 ]; then
      BERICHT+="$r: ABBRUCH - moeglicher Schluessel gefunden, nichts gesichert"$'\n'
    else
      BERICHT+="$r: ABBRUCH - Schluessel-Pruefung lief nicht durch, nichts gesichert"$'\n'
    fi
    FEHLER=1; continue
  fi

  if ! git diff --cached --quiet; then
    if ! git commit -q -m "Sicherung $DATUM"; then
      BERICHT+="$r: Speichern (commit) fehlgeschlagen"$'\n'; FEHLER=1; continue
    fi
  fi

  if git push -q origin HEAD 2>/tmp/github_sicherung_err.txt; then
    BERICHT+="$r: gesichert"$'\n'
  else
    BERICHT+="$r: Hochladen fehlgeschlagen - $(head -1 /tmp/github_sicherung_err.txt)"$'\n'; FEHLER=1
  fi
done

mkdir -p "$(dirname "$LOG")"
{ echo "=== $DATUM"; printf "%s" "$BERICHT"; } >> "$LOG"
echo
echo "════════ Ergebnis ════════"
printf "%s" "$BERICHT"
echo "══════════════════════════"
if [ $FEHLER -eq 0 ]; then
  melde "Alles gesichert ($DATUM)"
else
  melde "ACHTUNG: Sicherung unvollstaendig - Details im Terminal"
fi
