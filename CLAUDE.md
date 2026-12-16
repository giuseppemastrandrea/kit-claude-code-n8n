# Progetto: flussi n8n costruiti con Claude Code

## Com'è fatto

- n8n gira in locale con Docker (`docker-compose.yml`) su http://localhost:5678.
- La cartella `n8n-files/` del progetto è la cartella `/files` dentro n8n: è lo scambio di file fra agente e flussi.
- I flussi esportati da n8n stanno in `n8n-files/flussi/` e sono versionati con git.
- Il server MCP `n8n` (in `.mcp.json`) collega Claude Code al n8n locale.

## Regole

- Le chiavi stanno solo in `.env.local`, che non si legge. Se serve un valore, chiederlo alla persona.
- Nei nodi di n8n non si scrivono chiavi: si usano le credenziali di n8n, inserite dalla persona.
- Per costruire o modificare un flusso usare il subagente `costruttore-n8n`.
- Prima di dichiarare pronto un flusso, esportarlo e farlo controllare al subagente `revisore`.
- Non fermare né cancellare il container di n8n senza chiedere.

## Comandi utili

- Stato di n8n: `docker compose ps`
- Esportare i flussi: `docker compose exec n8n n8n export:workflow --all --separate --output=/files/flussi/`
