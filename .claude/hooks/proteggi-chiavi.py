"""Hook PreToolUse: impedisce all'agente di leggere il file delle chiavi.

Claude Code passa su stdin un JSON con il nome dello strumento e i suoi argomenti.
Se l'azione tocca il file .env (ma non .env.example), il hook esce con codice 2:
l'azione viene bloccata e il messaggio su stderr torna all'agente.
"""
import json
import re
import sys

dati = json.load(sys.stdin)
argomenti = json.dumps(dati.get("tool_input", {}))

# .env come nome di file, escluso .env.example
if re.search(r"(^|[\\/\s\"'=])\.env(?!\.example)\b", argomenti):
    print(
        "Bloccato dall'hook proteggi-chiavi: il file .env contiene le chiavi "
        "e non si legge. Se serve un valore, chiedilo alla persona.",
        file=sys.stderr,
    )
    sys.exit(2)

sys.exit(0)
