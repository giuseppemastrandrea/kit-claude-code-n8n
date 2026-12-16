# Kit di progetto: Claude Code + n8n

Struttura di base per costruire flussi n8n con Claude Code: n8n in locale con Docker, una cartella condivisa fra progetto e n8n, il collegamento MCP, i subagenti e la protezione delle chiavi.

## Come averne una copia

Su GitHub, in questa pagina: pulsante verde **Use this template**, poi **Create a new repository**. Si sceglie il nome e la visibilità (privata va bene) e si ottiene una copia propria, da clonare sul computer:

```sh
git clone https://github.com/<proprio-utente>/<nome-copia>.git
```

Senza account GitHub: pulsante **Code**, poi **Download ZIP**.

## Cosa contiene

| File o cartella | A cosa serve |
|---|---|
| `docker-compose.yml` | n8n in locale, con un volume per i dati e la cartella `n8n-files/` montata come `/files` |
| `n8n-files/` | scambio di file fra il progetto e i flussi; `flussi/` raccoglie i flussi esportati |
| `.mcp.json` | il server MCP di n8n, condiviso con chi usa il progetto |
| `.env.example` | l'elenco delle chiavi da inserire in `.env.local` |
| `CLAUDE.md` | istruzioni di progetto per Claude Code |
| `.claude/settings.json` | permessi condivisi, server MCP abilitato e hook |
| `.claude/hooks/proteggi-chiavi.py` | hook che impedisce all'agente di leggere i file delle chiavi |
| `.claude/agents/` | due subagenti: `costruttore-n8n` e `revisore` |
| `avvia-claude.sh`, `avvia-claude.ps1` | avviano Claude Code con le chiavi caricate |

Restano fuori da git: `.env.local`, `CLAUDE.local.md` (istruzioni personali), `.claude/settings.local.json` (permessi personali) e i file in `n8n-files/` diversi dai flussi esportati.

## Primo avvio

1. Avviare n8n: `docker compose up -d`, poi aprire http://localhost:5678 e creare l'utente.
2. In n8n abilitare il server MCP e generare il token di accesso.
3. Copiare `.env.example` in `.env.local` e incollare il token in `N8N_ACCESSO`.
4. Avviare Claude Code con `./avvia-claude.sh` (macOS e Linux) o `.\avvia-claude.ps1` (Windows).
5. In Claude Code, `/mcp` mostra se il server `n8n` è collegato.

Perché lo script di avvio: Claude Code sostituisce `${N8N_ACCESSO}` in `.mcp.json` con il valore presente nell'ambiente in cui parte; il file `.env.local` non lo apre da solo.

## I dati di n8n

- Flussi, credenziali cifrate e impostazioni stanno nel volume Docker `n8n_data`: restano anche se il container viene ricreato.
- `docker compose down` ferma n8n e conserva il volume; `docker compose down -v` cancella anche il volume, cioè tutti i flussi e le credenziali.
- La chiave che cifra le credenziali è nel volume: senza quel volume le credenziali salvate non si recuperano.
- Esportare i flussi nel progetto: `docker compose exec n8n n8n export:workflow --all --separate --output=/files/flussi/`. I file esportati non contengono le chiavi, ma possono contenere dati di prova salvati nei nodi: rileggerli prima di pubblicarli.

## Aggiungere un server MCP

In `.mcp.json`, una voce per server. Un server remoto ha `"type": "http"` e `"url"`; le chiavi si scrivono come `${NOME}` e il valore va in `.env.local`. Per abilitarlo senza conferma, aggiungere il nome in `enabledMcpjsonServers` di `.claude/settings.json`.

## Su GitHub

```sh
git init
git add .
git status          # controllare che .env.local non compaia
git commit -m "Struttura di base del progetto"
gh repo create nome-progetto --private --source . --push
```

## Requisiti

Docker Desktop, Claude Code, Python 3 (per l'hook) e, per la pubblicazione, git e la CLI `gh`.
