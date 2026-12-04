# WERKZEUGE — was Claude kann

> **Regel: Bevor du sagst „das geht nicht" — erst hier nachsehen.**
> Diese Datei bleibt bewusst auf einer Seite. Neues kommt nur rein, wenn etwas
> anderes rausfliegt. Details stehen woanders, hier steht nur, DASS es geht und WIE es heißt.
>
> **Stand:** 03.09.2026 · Pfade: `~/Documents/Claude/Projects/`

## Video & Medien

| Kann ich | Aufruf |
|---|---|
| **Video ansehen** (YouTube/TikTok/Vimeo/Datei) — Transkript + Einzelbilder | `bash Projects/tools/claude-video/watch.sh "<URL>" --detail transcript` · in Cowork vorher `yt-dlp` nachladen, siehe Projektgedächtnis |
| PDF anzeigen / durchblättern | MCP `pdf-viewer` |
| Bilder & PDFs lesen | Read-Tool (in Cowork: Datei vorher stagen) |

## E-Mail (Strato IMAP/SMTP)

| Kann ich | Aufruf |
|---|---|
| Postfach lesen (info@, rechnung@, anfrage@, ninox@) | `python3 scripts/check_inbox.py --from info --since JJJJ-MM-TT` |
| Gesendetes lesen | `check_inbox.py --folder sent` — **nie mit head/tail kürzen** |
| Anhänge ziehen | `check_inbox.py --save-attachments <ordner>` |
| Mail senden | `python3 scripts/send_email.py …` — **nur nach OWNER-GATE** |

## Kontakte & Kalender

| Kann ich | Aufruf |
|---|---|
| Kontakt nachschlagen | `python3 scripts/kontakt.py "Name"` |
| Adressbuch neu ziehen | `scripts/kontakte_export.py` (läuft täglich 06:45) |
| Fehlende Kontakte finden / anlegen | `kontakte_vorschlaege.py` → `kontakte_pflege.py` (erst PLAN, nie Dubletten) |
| Apple-Kalender lesen + schreiben | MCP `apple-calendar` |
| Google-Kalender / Gmail | MCP `Google_Calendar`, `Gmail` |

## CRM & Websites

| Kann ich | Aufruf |
|---|---|
| Anfragen, Angebote, Bands, Veranstalter, Verfügbarkeit | MCP `xmedia-crm` |
| Datenbank direkt abfragen | MCP `Supabase` |
| Website im Browser bedienen | MCP `Claude_Browser` (bevorzugt) oder `claude-in-chrome` |
| Newsletter / Listen / Kampagnen | MCP `brevo` |
| n8n-Workflows | Skill `xmedia-n8n` + `n8n-*`-Skills |

## Buchhaltung

| Kann ich | Aufruf |
|---|---|
| Belege einsammeln (4 Postfächer) | `python3 scripts/bh_ingest.py` |
| Freigegebene Belege ausliefern | `python3 scripts/bh_send.py` (4×/Tag 10/13/15/18) |
| HTML-Mail → Beleg-PDF | `bh_html2pdf.py` |
| Rechnung oder nicht? | `ist_rechnung.py` |
| Bewirtungsbeleg erzeugen | `bewirtung.py` |
| Dashboard bauen | `dashboard.py` |
| Darlehensstand (Janis Herb) | `python3 scripts/darlehen.py janis_herb --status` — **vor jeder Zahlung** |

## Aufgaben & Wissen

| Kann ich | Aufruf |
|---|---|
| Aufgaben führen | `Aufgaben/*.md` (Obsidian-Tasks) — Regeln: `module/aufgaben/AUFGABEN_OBSIDIAN.md` |
| Zuruf von unterwegs holen | Apple-Notiz „📥 Hub Inbox" — **Pflicht bei jedem Session-Start** |
| Wissensbasis-Index neu bauen | `python3 scripts/wissensbasis_index.py` |
| Notizen lesen/schreiben | MCP `Read_and_Write_Apple_Notes` |
| Todoist „Für Claude" | MCP `Todoist` (Projekt `6h33QX2Rp3VQCM6j`) |
| Projektgedächtnis | `project_memory_read` / `project_memory_write` — **wird bei Session-Start gelesen** |

## System & Wartung

| Kann ich | Aufruf |
|---|---|
| Hub durchchecken | `python3 scripts/audit_hub.py` |
| Staging aufräumen | `ansicht_dokumente_cleanup.py` (läuft täglich 06:50) |
| Zugangsdaten prüfen / sichern | `Zugangsdaten-pruefen.command` · `Zugangsdaten-sichern.command` |
| Backups (CRM-Code, CRM-DB, MCP) | `x-media/backup-*.command` |
| Auf dem Mac arbeiten (Shell, Dateien) | `device_bash` — **Löschen geht nicht**, `git push` auch nicht |
| Geplante Aufgaben anlegen | MCP `claude-code-remote` (create_trigger) |
| Mac mini = Dauer-Rechner (Jobs, Uhrzeiten, Notfall-Rückweg) | `_dach/MAC-MINI-STATUS.md` |

## Grenzen — das geht wirklich nicht

- **Löschen auf dem Mac** aus einer Cloud-Session → nach `_to_delete/` verschieben
- **`git push`** aus der Sandbox → nativ am Mac
- **YouTube-Transkript über den Browser** → dafür gibt es `watch.sh` (siehe oben)
- **Obsidian-Vault am iPhone** ohne Obsidian Sync (4 $/Monat)
