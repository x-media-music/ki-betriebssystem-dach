#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# GitHub-Sicherung — sichert Hub, Dach und x-media-Klammer auf GitHub
# Angelegt 02.12.2026. Laeuft NUR nativ auf dem Mac (Terminal).
#  - loescht keine Arbeitsdateien, ueberschreibt nichts auf GitHub (kein --force)
#  - bricht pro Ordner ab, wenn ein echter Schluessel auftauchen wuerde
#  - meldet das Ergebnis IMMER per Mitteilung, auch bei Erfolg
#  - seit 04.12.2026: holt VOR dem Speichern den GitHub-Stand (pull --rebase --autostash);
#    bei Konflikt: rebase --abort, Meldung "ACHTUNG – Konflikt", weiter mit naechstem Ordner
#  - seit 04.12.2026: nach vollem Erfolg Zeitstempel in logs/github_sicherung_letzter_erfolg.txt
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

  # NEU 04.12.2026: ZUERST den GitHub-Stand holen (Abgleich in beide Richtungen,
  # z. B. MacBook <-> Mac mini). Eigene, noch nicht gesicherte Aenderungen werden
  # dabei kurz beiseitegelegt (--autostash) und danach wieder eingesetzt.
  if ! git pull -q --rebase --autostash 2>/tmp/github_sicherung_err.txt; then
    if [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ]; then
      # Konflikt: alles zuruecksetzen auf den Stand vor dem Abgleich, nichts verlieren
      git rebase --abort >/dev/null 2>&1
      BERICHT+="$r: ACHTUNG – Konflikt, bitte Claude fragen (nichts gesichert, nichts veraendert)"$'\n'
    else
      BERICHT+="$r: Abgleich mit GitHub fehlgeschlagen - $(head -1 /tmp/github_sicherung_err.txt)"$'\n'
    fi
    FEHLER=1; continue
  fi
  # Sonderfall: Abgleich ok, aber die beiseitegelegten Aenderungen passen nicht
  # wieder hinein. Git hat sie sicher im Stash aufbewahrt -> nicht weiter anfassen.
  if [ -n "$(git diff --name-only --diff-filter=U)" ] || grep -qi "autostash resulted in conflicts" /tmp/github_sicherung_err.txt; then
    BERICHT+="$r: ACHTUNG – Konflikt, bitte Claude fragen (eigene Aenderungen liegen im Git-Stash)"$'\n'
    FEHLER=1; continue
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
  # NEU 04.12.2026: Zeitpunkt des letzten rundum erfolgreichen Laufs festhalten
  date '+%Y-%m-%d %H:%M:%S' > "$BASE/business_hub_Dirk_STARTER/logs/github_sicherung_letzter_erfolg.txt"
  melde "Alles gesichert ($DATUM)"
else
  melde "ACHTUNG: Sicherung unvollstaendig - Details im Terminal"
fi
