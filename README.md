# Lingua SRS

Un'app web per studiare il vocabolario di una lingua straniera con ripetizione spaziata (algoritmo FSRS). Funziona nel browser, su desktop e smartphone, senza installazione.

Pensata per lingue con alfabeto latino (inglese in primo luogo), ma utilizzabile con qualsiasi lingua che si scrive in caratteri latini.

## Funzionalità

- **Home**: sessione di ripasso giornaliera con flashcard. Swipe a destra "la so", a sinistra "non la so", in alto preferiti, in basso apre l'approfondimento.
- **Allenamento**: Speedy match (accoppiamento parole–traduzioni), Traduzione (scrivi e confronta), Frasi (riordino a caselle e completamento).
- **Vocabolario**: archivio con ricerca, filtri per stato e categoria, preferiti, modifica di ogni scheda, immagini, importazione ed esportazione CSV e backup JSON.
- **Frasario**: archivio separato di frasi d'esempio, con livello e parola chiave.
- **Dizionario personale**: incolla o importa elenchi, testi e file, con titoli e selezione multipla.
- **Dispense**: importazione di PDF o testo nella forma `vocabolo — definizione`, con la frase tra virgolette che diventa frase d'esempio.
- **Approfondimento**: ricerca in tutto il materiale, con note personali.
- **Statistiche**: parole per stato, andamento nel tempo, risposte corrette ed errate, parole più difficili.
- **Audio**: lettura ad alta voce tramite le voci del dispositivo (inglese, spagnolo, francese, tedesco).
- **Sincronizzazione** (opzionale): accesso con email tramite Supabase, per usare gli stessi dati su più dispositivi.

I dati restano nel browser (localStorage). Nessun dato viene inviato a un server, a meno che non attivi la sincronizzazione.

## Avvio rapido

Non serve alcun passaggio di build. Basta aprire `index.html` in un browser.

Per l'uso da telefono conviene pubblicarla (vedi sotto) e aprire il link.

## Pubblicazione su GitHub Pages

1. Crea un repository su GitHub, per esempio `lingua-srs`.
2. Nella cartella del progetto:

   ```bash
   git init
   git add .
   git commit -m "Prima versione di Lingua SRS"
   git branch -M main
   git remote add origin https://github.com/TUO-UTENTE/lingua-srs.git
   git push -u origin main
   ```

3. Su GitHub apri **Settings → Pages**, scegli **Deploy from a branch**, branch `main`, cartella `/ (root)`, poi **Save**.
4. Dopo un minuto l'app sarà disponibile su `https://TUO-UTENTE.github.io/lingua-srs/`.

## Importazione dei contenuti

### CSV (Vocabolario → Importa)

Intestazione con queste colonne, nell'ordine che preferisci (l'app le riconosce anche con il nome):

| Parola | Traduzione | Categorie | Tag | Frase | Traduzione frase |
|---|---|---|---|---|---|
| Daunting | scary / intimidating | Livello 1 | | Starting your career... | |

- Categorie e tag separati da `|`.
- Una categoria come `Livello 1` assegna il livello, usato per gli esercizi.
- Le righe senza parola o senza traduzione vengono saltate. Le parole già presenti non vengono duplicate.

Un file di esempio è in `examples/esempio.csv`.

### Dispense (PDF o testo)

Il riconoscimento segue questa forma:

```
Daunting — scary / intimidating. Starting your career can feel "intimidating or overwhelming".
```

- Il vocabolo viene prima del trattino (`—`, `–`) o dei due punti (`:`).
- La definizione è il testo dopo il trattino.
- La prima frase tra virgolette diventa la frase d'esempio: va sulla scheda e nel Frasario, con il vocabolo come parola chiave per l'esercizio "Completa".

Un esempio di testo è in `examples/esempio-dispensa.txt`.

I PDF vengono letti nel browser con [pdf.js](https://mozilla.github.io/pdf.js/), caricato da cdnjs: serve una connessione internet al momento dell'importazione.

### Frasario

Una frase per riga, nel formato `frase,traduzione,livello,parola chiave`:

```
She reads a book every night,Legge un libro ogni sera,1,reads
```

## Sincronizzazione (opzionale)

La sincronizzazione usa Supabase. Per attivarla con un progetto tuo:

1. Crea un progetto su [supabase.com](https://supabase.com).
2. Apri **SQL Editor** ed esegui il contenuto di `supabase/schema.sql`.
3. In **Authentication → URL Configuration** aggiungi l'URL della tua app (per esempio `https://TUO-UTENTE.github.io/lingua-srs/`) tra i Redirect URLs.
4. In `index.html` sostituisci `SB_URL` e `SB_KEY` (cerca `const SB_URL`) con l'URL e la chiave *anon public* del tuo progetto (Settings → API).
5. Nelle Impostazioni dell'app inserisci la tua email e apri il link ricevuto sullo stesso dispositivo.

Senza questi passaggi l'app funziona comunque in locale.

## Struttura del repository

```
lingua-srs/
├── index.html              app completa (HTML, CSS e JavaScript in un solo file)
├── README.md
├── LICENSE
├── .gitignore
├── supabase/
│   └── schema.sql          tabella e regole per la sincronizzazione
└── examples/
    ├── esempio.csv
    ├── esempio-dispensa.txt
    └── esempio-frasario.txt
```

## Note tecniche

- Nessuna dipendenza da installare. Le librerie esterne (SheetJS per Excel, pdf.js per i PDF, Supabase per la sincronizzazione) vengono caricate da CDN.
- L'algoritmo di ripetizione è FSRS con parametri predefiniti.
- Le chiavi di salvataggio nel browser sono `linguasrs.v1` e `lingua_email`.

## Licenza

Distribuito con licenza MIT, vedi `LICENSE`.
