# Abschlussbericht Mac-mini-Einrichtung — 04.12.2026

> Für den Claude-Chat, der die geplanten Aufgaben auf den Mac mini umstellt.
> Dauerhafter Stand: `_dach/MAC-MINI-STATUS.md`

## Erledigt / Offen / Braucht Dirk

| Erledigt ✅ | Offen ⏳ | Braucht Dirk 👤 |
|---|---|---|
| Bestandsaufnahme: Ordner vollständig, Zugangsdateien vorhanden, git 2.54 + python3 3.9.6 da | — | — |
| GitHub-Zugang (Git Credential Manager 2.7.1), `fetch` in allen 3 Repos ok | — | — |
| `pull --ff-only` in allen 3 Repos glatt; hängengebliebener MacBook-Stand vom 03.12. jetzt auf GitHub | `~/Alfred-Wissensbasis/` fehlt auf dem Mac mini (Alfred-Übergaben gehen hier nicht) | — |
| Sicherung in beide Richtungen (pull --rebase --autostash, Konflikt → abort + Meldung, Erfolgsdatei), bash -n ok, Testlauf: alle 3 gesichert | Geplante Claude-Aufgaben auf Mac mini umstellen (Claude-Chat) | — |
| Jobs Mac mini: GitHub-Sicherung 19:00 · Kontakte 06:45 (1.378 Kontakte) · Ansicht-Aufräumen 06:50 — alle per kickstart getestet, Exit 0 | | |
| **Fehler 78 gelöst:** Ursache = per AirDrop kopierte Protokolldateien (Merkmal `com.apple.macl`). Alte Protokolle → `logs/archiv/vom-MacBook-2026-12-04/` | | |
| MacBook-Umschalt-Skripte (abschalten + Notfall-Rückweg), bash -n ok, nicht ausgeführt | | |
| Node.js 26 + uv/Python 3.12 installiert; **alle 4 MCP-Server verbunden und in der App getestet**: `xmedia-crm`, `macos-contacts`, `brevo`, `apple-calendar` (Kalender- und Kontakte-Zugriff freigegeben) | | |
| `MAC-MINI-STATUS.md` angelegt, 1 Zeile in `WERKZEUGE.md` | | |
| Erweiterungen **Apple Notes, iMessage, pdf-viewer** vom MacBook übernommen, verbunden, Notizen-Zugriff erlaubt (iCloud-Notizen laden noch) | | |
| **MacBook umgeschaltet (17:40):** Kontakte + Ansicht-Aufräumen aus und geparkt, GitHub-Sicherung bleibt an. Repos auf GitHub-Stand, neuerer Buchhaltungs-Zähler erhalten | | |
| SSH Mac mini → MacBook eingerichtet (Schlüssel; Festplattenzugriff für Fernzugriff wieder AUS) | | |

> **Hinweis für die Umstellung der geplanten Aufgaben:** Der Buchhaltungs-Check lief bis heute auf dem MacBook.
> Sobald er auf dem Mac mini läuft, muss der Mac mini vorher den aktuellen `ingest_cursor.json` per Git haben
> (kommt mit der Sicherung um 19:00). Auf dem MacBook weiter aktiv: `crm-db-backup`, `crm-git-backup`, `setlistmaker.keepalive`.

## Abschalt-Skript aufs MacBook bringen (✅ am 04.12. per SSH erledigt — nur noch zur Info)

Nach der Sicherung heute um 19:00 am MacBook im Terminal:

```
git -C ~/Documents/Claude/Projects/_dach pull --ff-only
bash ~/Documents/Claude/Projects/_dach/MacBook-Routinen-abschalten.command
```

Die alte MacBook-Sicherung meldet um 19:00 evtl. „Hochladen fehlgeschlagen" — harmlos, verschwindet nach dem Pull.

## Geänderte / neue Dateien

| Datei | Art |
|---|---|
| `_dach/GitHub-Sicherung.command` | geändert (Backup `_dach/backups/GitHub-Sicherung.command.bak-20261204-1631`), schon auf GitHub |
| `business_hub/scripts/com.xmedia.hub.ansichtcleanup.plist` | geändert (Backup `business_hub/backups/…ansichtcleanup.plist.bak-20261204-1639`) |
| `_dach/WERKZEUGE.md` | 1 Zeile (Backup `_dach/backups/WERKZEUGE.md.bak-20261204-1648`) |
| `_dach/MAC-MINI-STATUS.md` | neu |
| `_dach/MAC-MINI-BERICHT-2026-12-04.md` | neu (dieser Bericht) |
| `_dach/MacBook-Routinen-abschalten.command` | neu |
| `_dach/MacBook-Routinen-wieder-an.command` | neu |
| `~/Library/LaunchAgents/com.xmedia.{github-sicherung, hub.kontakte, hub.ansichtcleanup}.plist` | neu (Mac mini) |
| `~/Library/Application Support/Claude/claude_desktop_config.json` | geändert (Backup `_dach/backups/claude_desktop_config.MacMini.bak-…json`) |
| `…/Application Support/Claude/claude_desktop_config.MacBook-2026-12-04.json` | AirDrop-Datei vom MacBook, aus Downloads verschoben (nicht in Git) |
| `business_hub/logs/github_sicherung_letzter_erfolg.txt` | neu |
| `business_hub/logs/archiv/vom-MacBook-2026-12-04/` (3 alte Protokolle) | verschoben |
| `business_hub/logs/_to_delete/probe-a/b/c.log` | Probe-Protokolle, löschbar |
| `~/.gitconfig` (Name/Mail), `~/macos-contacts-mcp/`, `~/apple-calendar-mcp/` (Python 3.12 via uv, Datumsfix, Backup `.backup2`), `~/.local/bin/uv` | neu |
| uv-Python `python3.12` neu signiert (Original in `~/apple-calendar-mcp/_to_delete/`) | geändert — Grund siehe MAC-MINI-STATUS.md |
