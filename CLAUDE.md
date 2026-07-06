# CLAUDE.md — DACH über die zwei x-media-Gehirne

> **Zweck:** Wegweiser über zwei getrennte, reife Systeme. Diese Datei **verweist und
> routet nur** — sie dupliziert nichts. Ein Detail steht immer nur an EINER Stelle
> (im jeweiligen Gehirn), nie hier.
>
> **Stand:** 06.07.2026 · **Dünn halten** — bei Änderungen nur Verweise/Routing pflegen.

---

## Die zwei Welten

| Gehirn | Rolle | Wurzel |
|---|---|---|
| **business_hub_Dirk_STARTER** | operativ (live-Steuerzentrale, Sekretariat Helen) | `…/Projects/business_hub_Dirk_STARTER/` |
| **x-media** | technisch (Code, CRM, Websites, n8n, Creative Studio) | `…/Projects/x-media/` |

Beide bleiben getrennt. Kein Verschmelzen.

---

## Routing-Regel — welches Gehirn ist zuständig?

| Wenn es um … geht | → Gehirn |
|---|---|
| Mail, Akquise, Angebot/Vertrag, Buchung/Booking, Buchhaltung/DATEV, Aufgaben/Fristen, Programme | **business_hub** |
| CRM, Websites (xmedia24, Landingpages, Hofbräu-Regiment, VIPS), n8n-Workflows, Creative Studio, Brevo-Technik, Code/Deploy | **x-media** |

Faustregel: **„Etwas nach außen tun / operativer Vorgang" → business_hub. „An einem System/Code bauen" → x-media.**
Im Zweifel: business_hub (dort gilt das OWNER-GATE).

---

## Einstiegspunkte

**business_hub (operativ)**
- Steuerung: `business_hub_Dirk_STARTER/CLAUDE.md`
- Kernregeln (immer laden): `business_hub_Dirk_STARTER/.claude/rules/00_core.md`
- Aktueller Stand / offene Vorgänge: `business_hub_Dirk_STARTER/MEMORY.md`

**x-media (technisch)**
- Landkarte: `x-media/CLAUDE.md`
- Kurzeinstieg: `x-media/README.md`

---

## Eiserne Regeln (Kurz-Erinnerung — verbindlich bleibt der jeweilige Ort)

- **OWNER-GATE gilt:** keine Aktion nach außen (Mail, Push, Deploy, Zahlung) ohne Dirks „Ja". Details: `…/rules/00_core.md`.
- **Live-Systeme nicht direkt anfassen** (CRM, n8n, laufende Routinen) — erst planen, dann handeln.
- **Secrets nie anfassen/committen:** `mail.env`, `*_keys.env`, `API-KEYS.md`, `tokens/`, `backups/`, `logs/`.
- **business_hub-Routinen laufen nur auf EINEM Host** (Doppelläufe vermeiden).

---

## Querschnitt (folgt — noch nicht aktiv)

| Thema | Phase | Status |
|---|---|---|
| GitHub-Sync (Backup, Multi-Device) | 2 | offen |
| Server (Hostinger VPS, SSH, Handy-Remote) | 3 | offen |
| Dashboard (beide Welten, Skill-Start, Status) | 4 | offen |

> Referenz-Planung: `../KI-Betriebssystem-Ebenenplan.md`, `../PROJEKT-Beschreibung.md`
