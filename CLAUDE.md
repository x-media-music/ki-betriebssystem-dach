# CLAUDE.md — DACH (jetzt: ALFRED)

> ## ⚙️ ZUERST: `_dach/WERKZEUGE.md`
> Dort steht auf **einer Seite**, was Claude kann und wie es aufgerufen wird.
> **Bevor du sagst „das geht nicht" — erst dort nachsehen.** (03.09.2026)


> ⚠️ **STATUS-WECHSEL (2026-07-16):** Die Dach-Rolle über die zwei x-media-Gehirne
> übernimmt ab sofort **ALFRED** — Dirks persönlicher Assistent, betrieben in **Hermes/Claude Code**.
>
> Das frühere statische Dach (nur eine Markdown-Landkarte) war ein *passiver Wegweiser*:
> es konnte beschreiben, aber nicht handeln, sich nicht erinnern, nicht koordinieren.
> **Alfred ist das lebende Dach:** Dauergedächtnis über Sessions, eigene Werkzeuge,
> proaktive Koordination und Delegation an Spezial-Agenten.
>
> **Alfreds Wissensbasis (Ebene 1, führend):** `~/Alfred-Wissensbasis/`
> — Start: `00_INDEX.md` · System-Brücke: `00_Bestehendes-System.md`
>
> Alte Landkarte als Backup: `CLAUDE.md.bak-20260716`.

---

## Prinzip (unverändert gültig)

- **Ein Detail lebt nur an EINER Stelle.** Alfreds Wissensbasis *verweist* auf die zwei
  Gehirne, sie *dupliziert* sie nicht.
- **Die zwei Gehirne bleiben unangetastete, geprüfte Werkzeuge.** Alfred fasst ihre
  Live-Systeme nicht direkt an, sondern nutzt sie über ihre eigenen Regeln.
- **OWNER-GATE gilt für alles nach außen** (Mail, Push, Deploy, Zahlung) — nur mit Dirks „Ja".

---

## Die zwei Welten (Ebene 2 — bleiben getrennt)

| Gehirn | Rolle | Wurzel |
|---|---|---|
| **business_hub_Dirk_STARTER** | operativ (Mail, Akquise, Booking, Buchhaltung/DATEV, Aufgaben) | `…/Projects/business_hub_Dirk_STARTER/` |
| **x-media** | technisch (Code, CRM, Websites, n8n, Creative Studio) | `…/Projects/x-media/` |

## Routing-Regel — welches Gehirn ist zuständig?

| Wenn es um … geht | → Gehirn |
|---|---|
| Mail, Akquise, Angebot/Vertrag, Buchung/Booking, Buchhaltung/DATEV, Aufgaben/Fristen, Programme | **business_hub** |
| CRM, Websites (xmedia24, Hofbräu-Regiment, VIPS u.a.), n8n-Workflows, Creative Studio, Brevo-Technik, Code/Deploy | **x-media** |
| **Business Pilot** (pilot.xmedia24.com) oder **Buchhaltungs-App** *programmieren* / deployen | **Pilot & Buchhaltung** (siehe unten) |

Faustregel: **„Etwas nach außen tun / operativer Vorgang" → business_hub. „An einem System/Code bauen" → x-media.** Im Zweifel: business_hub (dort gilt das OWNER-GATE).

---

## Drittes Projekt: „Pilot & Buchhaltung" (seit 16.09.2026)

Der **Business Pilot** (pilot.xmedia24.com, gebaut 15.09.2026) und der
**Buchhaltungsassistent** teilen sich EIN Supabase-Projekt (`hsvpjtpzsnfdpibdkxut`)
und EINEN Login. Ihre **Weiterentwicklung** läuft deshalb in einem eigenen Projekt —
nicht im business_hub (dort würde jede Code-Session das operative Start-Ritual mitziehen)
und nicht in x-media (dort ginge das Paar zwischen CRM und fünf Websites unter).

| Was | → wohin |
|---|---|
| Pilot **benutzen** (Eingang lesen, quittieren, Verlauf schreiben, `scripts/pilot.py`) | **business_hub** — bleibt operativ |
| Pilot **bauen** (`module/pilot/index.html`, `deploy.js`, `transkript.py`) | **Pilot & Buchhaltung** |
| Belege **verarbeiten** (DATEV-Routing, `bh_ingest.py`-Lauf, Beleg freigeben) | **business_hub** |
| Beleg-Pipeline **bauen** (`bh_*.py`, Frontend, Edge Functions, Migrationen) | **Pilot & Buchhaltung** |

**Ordner:** Ein Cowork-Projekt bindet nur EINEN Ordner dauerhaft. Projektordner ist
`…/x-media/buchhaltungsassistent` (klein, rein technisch); der Hub-Ordner
`…/business_hub_Dirk_STARTER` — dort liegen `module/pilot/` und die `bh_*`-Scripts —
wird **pro Session per `request_cowork_directory` nachgeladen**. Ohne ihn ist keine
Arbeit am Pilot möglich.
**Grenze:** Im Hub-Ordner werden dort AUSSCHLIESSLICH `module/pilot/` sowie
`scripts/pilot.py`, `bh_*.py` und `scan_to_buchhaltung.py` angefasst — `Aufgaben/`,
`wissensbasis/`, `module/buchhaltung/`, `.claude/rules/` und `logs/` gehören dem
operativen Hub und bleiben unberührt.

**Projektanweisung zum Einfügen:**
`business_hub_Dirk_STARTER/module/pilot/PROJEKT-ANWEISUNG_Pilot-Buchhaltung.md`
**Pilot-Doku:** `business_hub_Dirk_STARTER/module/pilot/LIESMICH.md`

---

## Einstiegspunkte

**Alfred (Ebene 1, führend)**
- Wissensbasis-Start: `~/Alfred-Wissensbasis/00_INDEX.md`
- System-Brücke (alle Regeln + Verweise): `~/Alfred-Wissensbasis/00_Bestehendes-System.md`

**business_hub (operativ)**
- Steuerung: `business_hub_Dirk_STARTER/CLAUDE.md`
- Kernregeln (immer laden): `business_hub_Dirk_STARTER/.claude/rules/00_core.md`
- Aktueller Stand / offene Vorgänge: `business_hub_Dirk_STARTER/MEMORY.md`

**x-media (technisch)**
- Landkarte: `x-media/CLAUDE.md`
- Kurzeinstieg: `x-media/README.md`

---

## Eiserne Regeln (verbindlich bleibt der jeweilige Ort)

- **OWNER-GATE:** keine Aktion nach außen ohne Dirks „Ja". Details: `…/rules/00_core.md`.
- **Live-Systeme nicht direkt anfassen** (CRM, n8n, laufende Routinen) — erst planen, dann handeln.
- **Secrets nie anfassen/committen:** `mail.env`, `*_keys.env`, `API-KEYS.md`, `tokens/`, `backups/`, `logs/`.
- **business_hub-Routinen laufen nur auf EINEM Host** (Doppelläufe vermeiden).

---

## 🤝 Automatische Übergabe an Alfred (verbindlich, seit 16.07.2026)

Alfred koordiniert, Claude Code baut. Damit **Dirk nicht Postbote** zwischen beiden sein muss,
meldet Claude Code wesentliche Ereignisse **selbstständig** an Alfred — ohne Erinnerung durch Dirk.

### Wann übergeben?

| Typ | Auslöser |
|---|---|
| `NEW_PROJECT` | neues Projekt, Produkt, Tool, Portal, Unternehmensthema, technische Initiative |
| `MAJOR_DECISION` | Richtungs-/Architektur-/Geschäftsentscheidung mit Wirkung über den aktuellen Task hinaus |
| `NEW_PARTNER` | neuer wichtiger Geschäftspartner, Dienstleister, dauerhafter Externer |
| `NEW_COST` | neue laufende Kosten, Abos, Verträge, wirtschaftlich relevante Verpflichtungen |
| `DEADLINE` | neue wichtige Frist, die Alfred koordinieren/überwachen muss |
| `RESPONSIBILITY_CHANGE` | Zuständigkeit zwischen Dirk, Alfred, Claude Code, Firmen oder Rollen ändert sich |
| `RISK` | wesentliches Sicherheits-, Betriebs-, Rechts- oder Geschäftsrisiko |

**Nicht übergeben:** Bugfix, einzelne Textänderung, Build repariert, Dependency-Update,
interner Refactor, technischer Zwischenschritt ohne dauerhafte Bedeutung. Das bleibt im Repo.

**Timing:** Bei `NEW_PROJECT` **vor bzw. unmittelbar zu Beginn** der substanziellen Umsetzung —
nicht erst am Session-Ende. Alfred soll koordinieren können, nicht im Rückspiegel erfahren.

### Wie übergeben?

Ausschließlich über das vorbereitete Skript — **nie** von Hand in Alfreds Wissensbasis schreiben:

```bash
python3 ~/Alfred-Wissensbasis/scripts/alfred_handoff.py submit \
  --type NEW_PROJECT \
  --project "PROJEKTNAME" --company "FIRMA ODER MARKE" \
  --summary "Zweck und Auftrag von Dirk" \
  --source "/ABSOLUTER/PFAD/ZUR/VERBINDLICHEN/DOKU" \
  --impact "Was Alfred dauerhaft wissen oder koordinieren muss" \
  --decision "offene Entscheidung oder: keine"
```

Erfolg ist **erst** erreicht bei `VERARBEITET: <id>` **und** `📥 Übergabe abgelegt: …/verarbeitet/…`.

**Keine technischen Details nach Alfred kopieren.** `--source` ist ein absoluter Pfad auf die
verbindliche Repo-/Projekt-Doku; die technische Wahrheit bleibt beim Code (→ Prinzip oben:
*ein Detail lebt nur an EINER Stelle*). Existiert das Repo noch nicht, auf die vorhandene
übergeordnete Planung zeigen und den Verweis nachführen, sobald die Projekt-`CLAUDE.md` existiert.

### Relevantes Ergebnis, aber kein Dauerwissen?

```bash
python3 ~/Alfred-Wissensbasis/scripts/alfred_handoff.py journal \
  --type DONE --result "…" --impact "…" --source "/ABS/PFAD" --task "… oder: keine"
```

Typen: `INFO` · `DONE` · `BLOCKED`. **Das Logbuch ist nur Historie.** Offene agentenübergreifende
Arbeit gehört in `~/Alfred-Wissensbasis/06_Team-Agenten/Offene-Aufgaben.md` — nie als
Statusverwaltung ins Logbuch.

### Wenn die Übergabe scheitert

```bash
python3 ~/Alfred-Wissensbasis/scripts/alfred_handoff.py list
python3 ~/Alfred-Wissensbasis/scripts/alfred_handoff.py process "…/00_Eingang/neu/DATEI.md"
```

- Übergabedatei **niemals löschen**, solange die Verarbeitung nicht bestätigt ist — der Inhalt darf nicht verloren gehen.
- **Keine Fakten erfinden**, um Pflichtfelder zu füllen. Echte Informationslücke → als offene Entscheidung eintragen.
- Dirk nur mit dem technischen Fehler belasten, wenn Wiederholung **und** Rückfallweg scheitern oder seine Entscheidung nötig ist.
- Dirk **nie** bitten, die Information selbst an Alfred weiterzugeben.

### Grenzen

- Direkte Aufträge **Dirk → Claude Code** bleiben ein regulärer Weg. Die Übergabe ersetzt keinen
  technischen Auftrag — sie informiert nur Alfred.
- **OWNER-GATE, Secrets-Schutz und Live-System-Regeln bleiben unverändert** (siehe „Eiserne Regeln").
