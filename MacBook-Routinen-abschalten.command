#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# MacBook-Routinen-abschalten — NUR AUF DEM MACBOOK ausfuehren!
# Angelegt 04.12.2026. Hintergrund: Kontakte-Abgleich (06:45) und
# Ansicht-Aufraeumen (06:50) laufen ab jetzt auf dem Mac mini und duerfen
# nie auf zwei Rechnern gleichzeitig laufen.
#
#  - schaltet com.xmedia.hub.kontakte und com.xmedia.hub.ansichtcleanup ab
#    (launchctl bootout) und PARKT die Job-Dateien in
#    ~/Library/LaunchAgents-abgeschaltet/ — sonst laedt macOS sie beim
#    naechsten Neustart wieder. Geloescht wird nichts.
#  - die GitHub-Sicherung (19:00) BLEIBT AN — sie gleicht nur ab.
#  - holt danach in den drei Ordnern den GitHub-Stand (nur --ff-only, also
#    nur wenn es ohne Konflikt geht), damit das MacBook die neue
#    Sicherung in beide Richtungen bekommt.
# Rueckweg: _dach/MacBook-Routinen-wieder-an.command
# Aufruf:  bash ~/Documents/Claude/Projects/_dach/MacBook-Routinen-abschalten.command
# ═══════════════════════════════════════════════════════════════
U=$(id -u)
LA="$HOME/Library/LaunchAgents"
PARK="$HOME/Library/LaunchAgents-abgeschaltet"
BASE="$HOME/Documents/Claude/Projects"
BERICHT=""
FEHLER=0
mkdir -p "$PARK"

for J in com.xmedia.hub.kontakte com.xmedia.hub.ansichtcleanup; do
  launchctl bootout "gui/$U/$J" 2>/dev/null
  if launchctl print "gui/$U/$J" >/dev/null 2>&1; then
    BERICHT+="$J: ACHTUNG - laeuft noch, Abschalten fehlgeschlagen"$'\n'; FEHLER=1; continue
  fi
  if [ -f "$LA/$J.plist" ]; then
    ZIEL="$PARK/$J.plist"
    [ -e "$ZIEL" ] && ZIEL="$PARK/$J.plist.$(date +%Y%m%d-%H%M%S)"
    if mv "$LA/$J.plist" "$ZIEL"; then
      BERICHT+="$J: abgeschaltet, Job-Datei geparkt"$'\n'
    else
      BERICHT+="$J: abgeschaltet, ABER Job-Datei konnte nicht geparkt werden"$'\n'; FEHLER=1
    fi
  else
    BERICHT+="$J: abgeschaltet (Job-Datei war nicht in LaunchAgents)"$'\n'
  fi
done

if launchctl print "gui/$U/com.xmedia.github-sicherung" >/dev/null 2>&1; then
  BERICHT+="com.xmedia.github-sicherung: bleibt AN (19:00)"$'\n'
else
  BERICHT+="com.xmedia.github-sicherung: war nicht aktiv (unveraendert gelassen)"$'\n'
fi

for r in business_hub_Dirk_STARTER _dach x-media; do
  if git -C "$BASE/$r" pull -q --ff-only 2>/dev/null; then
    BERICHT+="$r: GitHub-Stand geholt"$'\n'
  else
    BERICHT+="$r: GitHub-Stand NICHT geholt (kein glatter Abgleich) - bitte Claude fragen"$'\n'; FEHLER=1
  fi
done

echo
echo "════════ Ergebnis ════════"
printf "%s" "$BERICHT"
echo "--------------------------"
echo "Noch aktive xmedia-Jobs auf diesem Rechner:"
launchctl list | grep -i "com.xmedia" || echo "  (keine)"
echo "══════════════════════════"
if [ $FEHLER -eq 0 ]; then echo "ALLES OK."; else echo "ACHTUNG: siehe Zeilen oben."; fi
