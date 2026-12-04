# MAC-MINI-STATUS — Dauer-Rechner für die Routinen

> **Stand:** 04.12.2026 · Mac mini M1, macOS 27, Benutzer `dirkwoehrle`
> Regel: Hub-Routinen laufen **nur auf EINEM Rechner** — ab jetzt auf dem Mac mini.

## Was auf dem Mac mini läuft (launchd, `~/Library/LaunchAgents/`)

| Job | Uhrzeit | Was | Protokoll (`business_hub_Dirk_STARTER/logs/`) |
|---|---|---|---|
| `com.xmedia.hub.kontakte` | täglich 06:45 | Apple-Kontakte → `module/kontakte/kontakte.csv` (Test 04.12.: 1.378 Kontakte) | `kontakte_export_launchd.log`, `kontakte_export.log` |
| `com.xmedia.hub.ansichtcleanup` | täglich 06:50 | Ansicht-Dokumente aufräumen (verlustsicher) | `ansicht_cleanup.log`, Bericht `reports/ansicht_cleanup_report.md` |
| `com.xmedia.github-sicherung` | täglich 19:00 | Hub, _dach, x-media **abgleichen** (erst holen, dann sichern) | `github_sicherung_launchd.log`, `github_sicherung.log`, letzter Erfolg: `github_sicherung_letzter_erfolg.txt` |

Prüfen: `launchctl list | grep com.xmedia` · Einzeln testen: `launchctl kickstart gui/$(id -u)/<Job>`

## Was auf dem MacBook bleibt

- **GitHub-Sicherung 19:00** — darf auf beiden Rechnern laufen (holt vorher den GitHub-Stand).
- Kontakte-Abgleich + Ansicht-Aufräumen sind dort **seit 04.12.2026 17:40 abgeschaltet**
  (Job-Dateien geparkt in `~/Library/LaunchAgents-abgeschaltet/`, nichts gelöscht).
- Weiter nur auf dem MacBook: `com.xmedia.crm-db-backup`, `com.xmedia.crm-git-backup`, `com.xmedia.setlistmaker.keepalive`.
- MacBook-Repos am 04.12. auf GitHub-Stand gebracht (Backups: `business_hub/backups/macbook-vor-pull-20261204-174310/`);
  neuerer Buchhaltungs-Zähler (`ingest_cursor.json` 709/141979) blieb erhalten.

## Fernzugriff Mac mini → MacBook (SSH, seit 04.12.2026)

- `ssh dirkwoehrle@Laptop-von-Dirk.local` (Schlüssel `~/.ssh/id_ed25519` des Mac mini, kein Passwort nötig).
- MacBook: Entfernte Anmeldung AN, nur Benutzer „Dirk Wöhrle". **„Vollzugriff auf Festplatte für entfernte
  Benutzer" AUS** → `~/Documents` per SSH gesperrt. Für Arbeiten in Dokumente kurz einschalten, danach wieder aus.
- Ohne Festplattenzugriff geht: launchctl, `~/Library/LaunchAgents`, `~/Library/Application Support`.

## Notfall-Rückweg (Mac mini fällt aus)

1. Falls der Mac mini noch läuft: dort `launchctl bootout gui/$(id -u)/com.xmedia.hub.kontakte`
   und `…/com.xmedia.hub.ansichtcleanup`.
2. Auf dem MacBook: `bash ~/Documents/Claude/Projects/_dach/MacBook-Routinen-wieder-an.command`
   (per SSH vom Mac mini nur mit eingeschaltetem „Vollzugriff auf Festplatte für entfernte Benutzer" — das Skript liest aus Dokumente)
3. Geplante Claude-Aufgaben wieder auf das MacBook umstellen.

## Lokale MCP-Server (Claude-Desktop-App)

| Server | Stand Mac mini |
|---|---|
| `xmedia-crm` | ✅ verbunden (04.12. 16:53) · `npm ci` erledigt · Start getestet (20 Werkzeuge) |
| `macos-contacts` | ✅ verbunden (04.12. 16:53) · `~/macos-contacts-mcp` gebaut |
| `brevo` | ✅ verbunden (04.12. 16:53) · eingetragen (Schlüssel aus MacBook-Konfiguration) |
| `apple-calendar` | ✅ verbunden, Kalenderzugriff ok (04.12. 17:10) · `~/apple-calendar-mcp`, eigenes Python 3.12 über `uv` (`~/.local/bin/uv`), `mcp<2` fest, Datumsformat-Fix angewendet · Start getestet (17 Werkzeuge) |
| Apple Notes · iMessage · pdf-viewer | ✅ verbunden (04.12. 17:31) · vom MacBook übernommen (`Claude Extensions/`, `extensions-installations.json`) · Notizen-Zugriff erlaubt, iCloud-Notizen laden |

Config: `~/Library/Application Support/Claude/claude_desktop_config.json` · Node.js 26 unter `/usr/local/bin`.
MacBook-Vorlage (mit Schlüsseln, nicht in Git): `…/Application Support/Claude/claude_desktop_config.MacBook-2026-12-04.json`

## Stolperfalle (gelöst 04.12.2026)

**Fehler 78 (EX_CONFIG)** bei launchd-Jobs = Protokolldatei kam per AirDrop vom MacBook
(Merkmal `com.apple.macl`, nicht entfernbar). Lösung: alte Datei nach `logs/archiv/` verschieben,
launchd legt eine frische an. Alte Protokolle: `logs/archiv/vom-MacBook-2026-12-04/`.

**Kalender-Fehler „Keine Berechtigung zum Senden von Apple-Events an Calendar" trotz Schalter AN**
(Automation → python): Das `uv`-Python war nur „linker-signed" ohne Namen — damit ordnet macOS die
Freigabe nicht zu. Gelöst durch Neusignieren mit festem Namen:
`codesign -s - -f --identifier org.python.python3.12.calendar-mcp "$(readlink -f ~/apple-calendar-mcp/venv/bin/python3)"`
→ Claude-App neu starten → Abfrage „python möchte Kalender steuern" mit OK. **Nach jedem Python-Update wiederholen.**

## Noch offen

- `~/Alfred-Wissensbasis/` fehlt auf dem Mac mini (Alfred-Übergaben gehen hier nicht).
- Geplante Claude-Aufgaben auf den Mac mini umstellen (macht der Claude-Chat).
