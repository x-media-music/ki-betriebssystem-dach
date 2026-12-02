#!/bin/bash
# Richtet die taegliche GitHub-Sicherung um 19:00 Uhr ein (MacBook).
# Angelegt 02.12.2026. Einmal im Terminal ausfuehren:
#   bash ~/Documents/Claude/Projects/_dach/GitHub-Sicherung-einrichten.command
# Wieder abschalten:
#   launchctl bootout gui/$(id -u)/com.xmedia.github-sicherung
NAME="com.xmedia.github-sicherung"
PLIST="$HOME/Library/LaunchAgents/$NAME.plist"
SCRIPT="$HOME/Documents/Claude/Projects/_dach/GitHub-Sicherung.command"
LOGDIR="$HOME/Documents/Claude/Projects/business_hub_Dirk_STARTER/logs"
mkdir -p "$HOME/Library/LaunchAgents" "$LOGDIR"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$NAME</string>
  <key>ProgramArguments</key>
  <array><string>/bin/bash</string><string>$SCRIPT</string></array>
  <key>StartCalendarInterval</key>
  <dict><key>Hour</key><integer>19</integer><key>Minute</key><integer>0</integer></dict>
  <key>EnvironmentVariables</key>
  <dict><key>PATH</key><string>/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin</string></dict>
  <key>StandardOutPath</key><string>$LOGDIR/github_sicherung_launchd.log</string>
  <key>StandardErrorPath</key><string>$LOGDIR/github_sicherung_launchd.log</string>
</dict>
</plist>
PL
launchctl bootout "gui/$(id -u)/$NAME" 2>/dev/null
launchctl bootstrap "gui/$(id -u)" "$PLIST" && echo "Eingerichtet: taeglich 19:00 Uhr."
echo "Probelauf startet jetzt — rechts oben sollte gleich eine Mitteilung erscheinen."
launchctl kickstart "gui/$(id -u)/$NAME"
