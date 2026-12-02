#!/bin/bash
# Repariert den taeglichen Kontakte-Abgleich (06:45 Uhr) und startet ihn einmal sofort.
# Angelegt 02.12.2026. Aendert nichts am Adressbuch — liest es nur.
NAME="com.xmedia.hub.kontakte"
HUB="$HOME/Documents/Claude/Projects/business_hub_Dirk_STARTER"
LA="$HOME/Library/LaunchAgents"
LOG="$HUB/logs/kontakte_export.log"
mkdir -p "$LA"
cp "$HUB/scripts/$NAME.plist" "$LA/"
launchctl bootout "gui/$(id -u)/$NAME" 2>/dev/null
launchctl bootstrap "gui/$(id -u)" "$LA/$NAME.plist" && echo "Abgleich eingerichtet: taeglich 06:45 Uhr."
echo "Probelauf startet ..."
launchctl kickstart "gui/$(id -u)/$NAME"
sleep 8
echo "════════ Ergebnis ════════"
tail -n 4 "$LOG"
echo "══════════════════════════"
