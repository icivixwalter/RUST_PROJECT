"""AGGIORNA_ACCESS_SQLITE.py - scrive nel database SQLite di un macro le tabelle lette da Access.

Lo chiama solo BAT\\AGGIORNA_ACCESS_SQLITE.ps1, che legge Access con DAO e gli passa un file JSON.
Regola: 97_REGOLE\\REGOLE.md, regola 6.7 (Sincronizzazione Access -> SQLite).

Uso:  python AGGIORNA_ACCESS_SQLITE.py <file.json> <database.sqlite> <prefisso>
  <prefisso>  inizio obbligatorio del nome di ogni tabella (per esempio 05_ANAG_): un micro scrive solo le sue.

Per ogni tabella, tutto in una sola transazione (un errore annulla l'intera copia):
  - crea la tabella se manca (campi di Access, chiave primaria di Access, piu' ATTIVO se Access non ce l'ha);
  - aggiunge le colonne nuove di Access, non ne toglie;
  - record nuovo -> si inserisce; record diverso -> si aggiorna; record uguale -> non si tocca;
  - record che in Access non c'e' piu' -> ATTIVO = 0, non si cancella (regola d'oro 7);
  - controllo finale: ogni record di Access e' in SQLite con gli stessi valori, ogni altro record ha ATTIVO = 0.
Ogni riga stampata va nel log dello script PowerShell. Uscita: 0 copia fatta e controllata, 2 errore.
"""
import json
import sqlite3
import sys

# colonna aggiunta alle tabelle che in Access non hanno ATTIVO: 1 = il record c'e' in Access, 0 = tolto in Access
ATTIVO = 'ATTIVO'


def q(nome):
    """Nome tra virgolette doppie, per SQLite (i nomi cominciano con una cifra, per esempio 05_ANAG_TB01)."""
    return '"' + nome.replace('"', '""') + '"'


def colonne_sqlite(con, tabella):
    """Colonne che la tabella ha gia' in SQLite (lista vuota se la tabella non esiste)."""
    return [r[1] for r in con.execute('PRAGMA table_info(%s)' % q(tabella))]


def prepara_tabella(con, t):
    """Crea la tabella o aggiunge le colonne nuove; restituisce True se Access non ha ATTIVO (lo gestisce la copia)."""
    nome, campi, chiave = t['tabella'], t['campi'], t['chiave']
    nomi = [c['nome'] for c in campi]
    attivo_aggiunto = ATTIVO not in nomi
    esistenti = colonne_sqlite(con, nome)
    if not esistenti:
        # tabella nuova: campi di Access con il loro tipo, chiave primaria uguale a quella di Access
        righe = ['%s %s' % (q(c['nome']), c['tipo']) for c in campi]
        if attivo_aggiunto:
            righe.append('%s INTEGER NOT NULL DEFAULT 1' % q(ATTIVO))
        righe.append('PRIMARY KEY (%s)' % ', '.join(q(k) for k in chiave))
        con.execute('CREATE TABLE %s (%s)' % (q(nome), ', '.join(righe)))
        print('  %s: tabella creata (%d campi, chiave %s)' % (nome, len(campi), '+'.join(chiave)))
        return attivo_aggiunto
    # tabella che c'e' gia': solo colonne nuove, nessuna si toglie
    for c in campi:
        if c['nome'] not in esistenti:
            con.execute('ALTER TABLE %s ADD COLUMN %s %s' % (q(nome), q(c['nome']), c['tipo']))
            print('  %s: colonna nuova %s' % (nome, c['nome']))
    if attivo_aggiunto and ATTIVO not in esistenti:
        con.execute('ALTER TABLE %s ADD COLUMN %s INTEGER NOT NULL DEFAULT 1' % (q(nome), q(ATTIVO)))
    return attivo_aggiunto


def uguali(a, b):
    """Confronto di due valori come li vede SQLite (True e 1 sono uguali, 2.0 e 2 anche)."""
    if isinstance(a, bool):
        a = int(a)
    if isinstance(b, bool):
        b = int(b)
    return a == b


def copia_tabella(con, t):
    """Allinea una tabella: inserisce i nuovi, aggiorna i diversi, segna ATTIVO = 0 i tolti. Restituisce i conteggi."""
    nome, chiave = t['tabella'], t['chiave']
    nomi = [c['nome'] for c in t['campi']]
    attivo_aggiunto = prepara_tabella(con, t)
    letti = nomi + ([ATTIVO] if attivo_aggiunto else [])
    # record che ci sono gia' in SQLite, per chiave
    presenti = {}
    for r in con.execute('SELECT %s FROM %s' % (', '.join(q(c) for c in letti), q(nome))):
        riga = dict(zip(letti, r))
        presenti[tuple(riga[k] for k in chiave)] = riga
    nuovi = modificati = disattivati = 0
    viste = set()
    for riga in t['righe']:
        k = tuple(riga[c] for c in chiave)
        if k in viste:
            raise ValueError('%s: chiave doppia in Access %r' % (nome, k))
        viste.add(k)
        vecchia = presenti.get(k)
        valori = dict(riga)
        if attivo_aggiunto:
            valori[ATTIVO] = 1
        if vecchia is None:
            con.execute('INSERT INTO %s (%s) VALUES (%s)' % (q(nome), ', '.join(q(c) for c in valori), ', '.join('?' * len(valori))),
                        list(valori.values()))
            nuovi += 1
        elif any(not uguali(valori[c], vecchia[c]) for c in valori):
            altri = [c for c in valori if c not in chiave]
            con.execute('UPDATE %s SET %s WHERE %s' % (q(nome), ', '.join('%s = ?' % q(c) for c in altri),
                                                     ' AND '.join('%s = ?' % q(c) for c in chiave)),
                        [valori[c] for c in altri] + list(k))
            modificati += 1
    # record tolti in Access: restano, con ATTIVO = 0
    for k, vecchia in presenti.items():
        if k not in viste and vecchia.get(ATTIVO, 1) not in (0, False):
            con.execute('UPDATE %s SET %s = 0 WHERE %s' % (q(nome), q(ATTIVO), ' AND '.join('%s = ?' % q(c) for c in chiave)), list(k))
            disattivati += 1
    return nuovi, modificati, disattivati


def controlla(con, t):
    """Controllo finale: restituisce l'elenco delle differenze tra Access e SQLite (vuoto se coincidono)."""
    nome, chiave = t['tabella'], t['chiave']
    nomi = [c['nome'] for c in t['campi']]
    colonne = colonne_sqlite(con, nome)
    presenti = {}
    for r in con.execute('SELECT %s FROM %s' % (', '.join(q(c) for c in colonne), q(nome))):
        riga = dict(zip(colonne, r))
        presenti[tuple(riga[k] for k in chiave)] = riga
    errori = []
    viste = set()
    for riga in t['righe']:
        k = tuple(riga[c] for c in chiave)
        viste.add(k)
        s = presenti.get(k)
        if s is None:
            errori.append('manca il record %r' % (k,))
        elif any(not uguali(riga[c], s[c]) for c in nomi):
            errori.append('record diverso %r' % (k,))
        elif ATTIVO not in nomi and s[ATTIVO] != 1:
            errori.append('record %r con ATTIVO = 0 ma presente in Access' % (k,))
    for k, s in presenti.items():
        if k not in viste and s.get(ATTIVO, 1) not in (0, False):
            errori.append('record %r attivo in SQLite ma assente in Access' % (k,))
    return errori


def main():
    """Legge il JSON, copia tutte le tabelle in una transazione, controlla e stampa l'esito."""
    if len(sys.argv) != 4:
        print('ERRORE: uso AGGIORNA_ACCESS_SQLITE.py <file.json> <database.sqlite> <prefisso>')
        return 2
    file_json, file_db, prefisso = sys.argv[1:4]
    with open(file_json, encoding='utf-8-sig') as f:
        dati = json.load(f)
    tabelle = dati['tabelle']
    # un micro scrive solo le sue tabelle (CLAUDE.md, regola pratica 1)
    for t in tabelle:
        if not t['tabella'].startswith(prefisso):
            print('ERRORE: la tabella %s non comincia con %s: non e\' del micro' % (t['tabella'], prefisso))
            return 2
        if not t['chiave']:
            print('ERRORE: la tabella Access di %s non ha la chiave primaria (regola 6.7)' % t['tabella'])
            return 2
    con = sqlite3.connect(file_db, isolation_level=None)
    try:
        con.execute('BEGIN IMMEDIATE')
        for t in tabelle:
            n, m, d = copia_tabella(con, t)
            print('  %-28s Access %5d   nuovi %4d   modificati %4d   ATTIVO=0 %4d' % (t['tabella'], len(t['righe']), n, m, d))
        errori = []
        for t in tabelle:
            errori += ['%s: %s' % (t['tabella'], e) for e in controlla(con, t)]
        if errori:
            con.execute('ROLLBACK')
            for e in errori[:20]:
                print('  CONTROLLO: ' + e)
            print('ERRORE: il controllo finale ha trovato %d differenze; nessuna modifica salvata' % len(errori))
            return 2
        con.execute('COMMIT')
        print('  CONTROLLO FINALE: OK, tabella per tabella i record coincidono con Access')
        return 0
    except Exception as e:  # qualsiasi errore annulla tutta la copia
        if con.in_transaction:
            con.execute('ROLLBACK')
        print('ERRORE: %s; nessuna modifica salvata' % e)
        return 2
    finally:
        con.close()


if __name__ == '__main__':
    sys.exit(main())
