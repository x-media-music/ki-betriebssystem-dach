#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# MacBook-Routinen-wieder-an — NOTFALL-RUECKWEG, NUR AUF DEM MACBOOK!
# Angelegt 04.12.2026. Nur ausfuehren, wenn der Mac mini ausfaellt.
# Vorher auf dem Mac mini die zwei Jobs abschalten, falls er noch laeuft
# (Routinen nie auf zwei Rechnern gleichzeitig!):
#   launchctl bootout gui/$(id -u)/com.xmedia.hub.kontakte
#   launchctl bootout gui/$(id -u)/com.xmedia.hub.ansichtcleanup
#
#  - schaltet Kontakte-Abgleich (06:45) und Ansicht-Aufraeumen (06:50)
#    wieder ein. Die Job-Dateien werden FRISCH aus dem Hub-Ordner
#    (business_hub_Dirk_STARTER/scripts/) geschrieben — dort steht die
#    reparierte Fassung mit Start ueber /bin/bash. Die geparkten Dateien
#    in ~/Library/LaunchAgents-abgeschaltet/ bleiben als Sicherung liegen.
#  - die GitHub-Sicherung bleibt unveraendert.
# Aufruf:  bash ~/Documents/Claude/Projects/_dach/MacBook-Routinen-wieder-an.command
# ═══════════════════════════════════════════════════════════════
U=$(id -u)
LA="$HOME/Library/LaunchAgents"
HUB="$HOME/Documents/Claude/Projects/business_hub_Dirk_STARTER"
BERICHT=""
FEHLER=0
mkdir -p "$LA" "$HUB/logs"

for J in com.xmedia.hub.kontakte com.xmedia.hub.ansichtcleanup; do
  QUELLE="$HUB/scripts/$J.plist"
  if [ ! -f "$QUELLE" ] || ! plutil -lint -s "$QUELLE"; then
    BERICHT+="$J: FEHLER - Vorlage fehlt oder ist beschaedigt ($QUELLE)"$'\n'; FEHLER=1; continue
  fi
  # frisch schreiben (cat statt cp: keine AirDrop-/Quarantaene-Merkmale mitkopieren)
  cat "$QUELLE" > "$LA/$J.plist"
  launchctl bootout "gui/$U/$J" 2>/dev/null
  if launchctl bootstrap "gui/$U" "$LA/$J.plist"; then
    BERICHT+="$J: wieder AN"$'\n'
  else
    BERICHT+="$J: FEHLER beim Einschalten"$'\n'; FEHLER=1
  fi
done

echo
echo "════════ Ergebnis ════════"
printf "%s" "$BERICHT"
echo "--------------------------"
echo "Aktive xmedia-Jobs auf diesem Rechner:"
launchctl list | grep -i "com.xmedia" || echo "  (keine)"
echo "--------------------------"
echo "Test von Hand (optional):"
echo "  launchctl kickstart gui/$U/com.xmedia.hub.kontakte"
echo "  -> danach: tail $HUB/logs/kontakte_export_launchd.log"
echo "Faellt dort 'last exit code = 78' auf: alte Protokolldatei"
echo "(…_launchd.log bzw. ansicht_cleanup.log) nach logs/archiv/ verschieben, neu starten."
echo "══════════════════════════"
if [ $FEHLER -eq 0 ]; then echo "ALLES OK."; else echo "ACHTUNG: siehe Zeilen oben."; fi
