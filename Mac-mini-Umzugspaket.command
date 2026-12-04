#!/bin/bash
# Packt alles, was der Mac mini braucht, in EINE Datei auf den Schreibtisch.
# Ohne node_modules/.next (werden auf dem Mac mini nicht gebraucht).
# Angelegt 04.12.2026. Aendert nichts an den Originalordnern.
cd "$HOME/Documents/Claude/Projects" || exit 1
ZIEL="$HOME/Desktop/mac-mini-umzug.tar"
echo "Packe ... (dauert ein paar Minuten)"
tar -cf "$ZIEL" --exclude='node_modules' --exclude='.next' --exclude='.DS_Store' \
  business_hub_Dirk_STARTER _dach uploads BREVO-Account x-media
echo "════════ Ergebnis ════════"
ls -lh "$ZIEL" | awk '{print "Fertig: " $9 "  (" $5 ")"}'
echo "══════════════════════════"
