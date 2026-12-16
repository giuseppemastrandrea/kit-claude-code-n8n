#!/usr/bin/env sh
# Avvia Claude Code con le chiavi di .env.local caricate nell'ambiente.
# Claude Code legge le variabili di .mcp.json (per esempio ${N8N_ACCESSO})
# dall'ambiente in cui parte: non apre da solo il file .env.local.
set -e
cd "$(dirname "$0")"
if [ ! -f .env.local ]; then
  echo "Manca .env.local: copiare .env.example in .env.local e inserire i valori." >&2
  exit 1
fi
set -a
. ./.env.local
set +a
exec claude "$@"
