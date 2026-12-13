# -*- coding: utf-8 -*-
"""Registra le attivita' di Claude Code (chiamato dagli hook di .claude/settings.local.json).

Legge da stdin il JSON dell'hook e aggiunge UNA riga al log del giorno:
    LOG\\CLAUDE_ATTIVITA\\CLAUDE_ATTIVITA_<AAAA_MM_GG>.log
formato:  HH:MM:SS|STATO|testo      (STATO: RICHIESTA, LAVORO, FATTO, ERRORE, ATTESA, FERMO, AVVIO)
La finestra a destra (BAT\\ATTIVITA_CLAUDE.ps1) legge questo file.
Non blocca mai Claude: qualunque errore viene ignorato e l'uscita e' sempre 0.
Regola 7: il log non si cancella, si aggiunge (un file per giorno).
"""
import datetime
import json
import pathlib
import sys

RADICE = pathlib.Path(__file__).resolve().parent.parent


def corto(testo, n=110):
    testo = ' '.join(str(testo or '').split())
    return testo if len(testo) <= n else testo[: n - 3] + '...'


def descrivi_strumento(nome, inp):
    if not isinstance(inp, dict):
        return nome
    for chiave in ('description', 'file_path', 'path', 'pattern', 'command', 'query', 'skill', 'url'):
        if inp.get(chiave):
            valore = inp[chiave]
            if chiave in ('file_path', 'path'):
                valore = pathlib.PurePath(str(valore)).name or valore
            return '%s: %s' % (nome, corto(valore, 95))
    return nome


def riga(dati):
    ev = dati.get('hook_event_name', '')
    nome = dati.get('tool_name', '')
    inp = dati.get('tool_input', {})
    if ev == 'UserPromptSubmit':
        return 'RICHIESTA', corto(dati.get('prompt', ''))
    if ev == 'PreToolUse':
        return 'LAVORO', descrivi_strumento(nome, inp)
    if ev == 'PostToolUse':
        return 'FATTO', descrivi_strumento(nome, inp)
    if ev == 'PostToolUseFailure':
        return 'ERRORE', descrivi_strumento(nome, inp)
    if ev == 'Notification':
        return 'ATTESA', corto(dati.get('message', 'Claude aspetta una tua risposta'))
    if ev == 'Stop':
        return 'FERMO', 'ho finito: aspetto la tua prossima richiesta'
    if ev == 'SessionStart':
        return 'AVVIO', 'sessione di Claude avviata (%s)' % dati.get('source', '')
    return 'ALTRO', corto(ev)


def main():
    try:
        dati = json.loads(sys.stdin.buffer.read().decode('utf-8', 'replace') or '{}')
    except Exception:
        dati = {}
    try:
        stato, testo = riga(dati)
        ora = datetime.datetime.now()
        cartella = RADICE / 'LOG' / 'CLAUDE_ATTIVITA'
        cartella.mkdir(parents=True, exist_ok=True)
        f = cartella / ('CLAUDE_ATTIVITA_%s.log' % ora.strftime('%Y_%m_%d'))
        with open(f, 'a', encoding='utf-8') as out:
            out.write('%s|%s|%s\n' % (ora.strftime('%H:%M:%S'), stato, testo.replace('|', '/')))
    except Exception:
        pass
    return 0


if __name__ == '__main__':
    sys.exit(main())
