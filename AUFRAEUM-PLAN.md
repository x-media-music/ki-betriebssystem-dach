# Aufräum-Plan — Ebene 1 verschlanken

**Status:** ⚠️ ENTWURF — nichts angefasst, Freigabe offen · **Erstellt:** 03.09.2026

---

## Das Prinzip

> **Was immer gelesen werden muss, muss klein sein. Alles andere wird auf Zuruf geholt.**

| Ebene | Bild | Inhalt |
|---|---|---|
| **1** | Schreibtisch | Wird bei JEDEM Sitzungsstart gelesen |
| **2** | Aktenschrank im Raum | Thematisch, wird geladen wenn das Thema kommt |
| **3** | Archiv im Keller | Nachschlagewerk, Historie |

**Kriterium für Ebene 1:**
**Was Schaden verhindert oder das Verhalten steuert, bleibt oben. Was man nachschlägt, wandert.**

**Es wird nichts gelöscht.** Inhalte ziehen um, an der alten Stelle bleibt ein Verweis.

---

## Ausgangslage

| Datei | heute | Ziel |
|---|---|---|
| `x-media/CLAUDE.md` | 21.496 | **~7.000** |
| `hub/MEMORY.md` | 20.076 | **~6.000** |
| `hub/.claude/rules/00_core.md` | 16.816 | ~13.000 |
| `_dach/CLAUDE.md` | 6.786 | **~4.000** |
| `hub/CLAUDE.md` | 6.522 | ~5.000 |
| `_dach/WERKZEUGE.md` (neu) | 3.921 | bleibt |
| **Summe** | **75.617** | **~38.000** |

Rund die Hälfte. Nicht mehr — der Rest sind echte Regeln, die oben bleiben müssen.

---

## Datei für Datei

### `x-media/CLAUDE.md` — der größte Hebel

**Bleibt oben:** Pfad-Override-Tabelle (verhindert Arbeit in falschen Ordnern) · die 12 goldenen
Regeln · Wer & Was (kurz) · Kurzliste der Projekte mit Ordner + Live-URL · Verweis auf `WERKZEUGE.md`

> 🔒 **Bleibt ebenfalls oben — Korrektur vom 03.09.2026:** die Tabelle **„Welcher Skill für was"**
> und der Hinweis auf **veraltete Skills**. Sie steuern das Verhalten (welcher Aktenschrank vor
> der Arbeit geöffnet wird) und fallen damit unter das Kriterium für Ebene 1. Ohne sie weiß
> Claude nicht, was es vor einer Änderung an CRM/Website/n8n/Brevo lesen muss.
> Ebenso bleibt oben: die **Abhängigkeits-Karte** (noch zu erstellen).

| Wandert nach | Inhalt |
|---|---|
| `x-media/docs/architektur.md` | Kernsystem-Diagramm (Supabase / CRM / Website / n8n / Brevo) |
| `x-media/docs/projekt-register.md` | Volles Register mit GitHub-Repos, Stack, Historie |
| `x-media/docs/ablage-und-dienste.md` | „Wo liegt was" — lokal, Dropbox, Cloud-Dienste |
| `x-media/docs/skill-status.md` | Skill-Status-Override + veraltete Skills |
| `x-media/docs/technische-schulden.md` | Die 8 offenen Themen |
| bereits erledigt | „Persönliche Werkzeuge" → steht in `_dach/WERKZEUGE.md` |

### `hub/MEMORY.md` — zwei alte Statusberichte

Von 158 Zeilen sind **77 Zeilen alte Standberichte.**

**Bleibt oben:** Nordstern · User · Project · Feedback-Index · Reference-Index

| Wandert nach | Inhalt |
|---|---|
| `logs/archiv/stand-2026-07-17.md` | Kompletter Stand vom 17.07. (Postfächer, Todoist-Reaktivierung, gelernte CSV-Fallen) |
| nur Index-Zeile | „Stand 31.08. Darlehen" — der Sachverhalt steht bereits vollständig in `wissensbasis/D/Darlehen-Janis-Herb.md` und `module/darlehen/README.md` |
| nur Index-Zeile | Pre-Seed-Abschnitt |

⚠️ **Vor dem Archivieren zu prüfen:** Im 17.07.-Block stehen zwei technische Lehren
(CSV-Feldzahl-Check, `[TD:]`-Regex). Die gehören **nicht ins Archiv**, sondern als
zwei Zeilen ins Regelwerk — sonst geht echtes Betriebswissen verloren.

### `_dach/CLAUDE.md` — der Alfred-Block

Über die Hälfte der Datei beschreibt die **Übergabe an Alfred** (wann, wie, was bei Fehlschlag,
Grenzen). Alfred liegt unter `~/Alfred-Wissensbasis/` und ist aktuell nicht im Spiel.

**Bleibt oben:** Routing-Regel (operativ ↔ technisch) · die zwei Welten · eiserne Regeln ·
Einstiegspunkte
**Wandert nach `_dach/alfred-uebergabe.md`:** die komplette Übergabe-Mechanik, mit einer
Index-Zeile im Dach.

### `hub/.claude/rules/00_core.md` — fast alles bleibt

Das sind echte Verhaltensregeln, die gehören oben hin. Nur zwei Auslagerungen:

| Wandert nach | Inhalt |
|---|---|
| Verweis auf `module/signaturen/` | Die vollen Firmen-Signaturen — sie liegen dort bereits als HTML. Oben bleibt nur: welche Signatur wann |
| `vorlagen/wissensbasis-akte.md` | Die Akten-Vorlage („Das Wichtigste" / „Verlauf") |

### `hub/CLAUDE.md` — zwei Straffungen

| Wandert | Inhalt |
|---|---|
| auf 3 Zeilen kürzen | Darlehens-Check — die Details stehen in `module/darlehen/README.md` |
| Verweis | Mail-Einrichtung — steht in `scripts/README.md` |

---

## Die vier Gedächtnis-Orte

Heute steht „was Claude wissen soll" an vier Stellen mit Überschneidungen:

| Ort | Rolle heute | Rolle danach |
|---|---|---|
| `.claude/rules/` | Verhaltensregeln | **Verhalten** — unverändert |
| Projektgedächtnis (49 Themen + Index) | Betriebswissen, Entscheidungen | **Betriebswissen** — unverändert |
| `wissensbasis/` | Sachwissen zu Partnern/Vorgängen | **Sachwissen** — unverändert |
| `hub/memory/feedback_*.md` (15 Dateien) | überlappt mit beiden oberen | **wird aufgelöst** |

**Zum Auflösen:** Jede der 15 Dateien einzeln prüfen — steht der Inhalt schon in `00_core.md`
oder im Projektgedächtnis? Wenn ja: Verweis. Wenn nein: dorthin überführen. Danach wird
`hub/memory/` zum Archiv.

Das ist der einzige Schritt, der **Urteil braucht** — er geht nur gemeinsam mit dir.

---

## Reihenfolge und Risiko

| Schritt | Was | Risiko | Dauer |
|---|---|---|---|
| **1** | Ordner `docs/`, `logs/archiv/` anlegen; alle Auslagerungen 1:1 verschieben, Verweise setzen | **gering** — reines Verschieben, Backups in `backups/` | ~1 h |
| **2** | Die zwei technischen Lehren aus dem 17.07.-Block ins Regelwerk heben | gering | 10 Min |
| **3** | `hub/memory/` auflösen — 15 Dateien gemeinsam durchgehen | mittel, braucht dein Urteil | 1 Session |
| **4** | Nachmessen: liegt Ebene 1 unter 40.000 Zeichen? | — | 5 Min |

**Rückweg:** Von jeder angefassten Datei liegt vorher eine Kopie in `backups/`.
Gelöscht wird nichts — auch nicht in Schritt 3.

---

## Was NICHT angefasst wird

`Aufgaben/` · Inhalte der `wissensbasis/` · `module/` · `scripts/` · CRM · Buchhaltung ·
`vorlagen/` · alles unter `x-media/` außer der `CLAUDE.md`

---

## Was du entscheiden musst

1. **Schritt 1 und 2 jetzt?** Reines Verschieben, ich kann das allein.
2. **`hub/memory/` auflösen — ja?** Das ist der Schritt mit Urteil, dafür brauche ich dich.
3. **Alfred-Block:** auslagern (Vorschlag) oder ganz streichen, weil nicht im Einsatz?
4. **Committen danach** — nativ am Mac, mit deiner Freigabe.
