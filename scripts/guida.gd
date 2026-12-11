class_name Guida
extends RefCounted
## La partita guidata: un primo capitolo a 3 giocatori preparato in anticipo (seme fisso, preparazione
## «Conflitto»), in cui la guida spiega ogni passo, indica la scelta consigliata e commenta le mosse
## dei Rivali. Dopo il primo capitolo, o se scegli diversamente, la guida continua con consigli generali
## (la scelta consigliata è quella dell'IA) e con le note sulle regole la prima volta che servono.
##
## Le chiavi numeriche sono il numero della decisione nella partita (m.s["decisioni"]): la sequenza è
## deterministica, quindi ogni passo è controllato con il testo della domanda e dell'opzione.
## Zone che si possono evidenziare: mappa, giocatori, ambizioni, corte, diario, mano, scelte, alto.

const SEME := 2027
const GIOCATORI := 3

## Pagine introduttive, prima della prima decisione. "vedi": sistemi da illuminare sulla mappa.
const INTRO := [
{"z": [], "t": """[b]Benvenuto alla partita guidata.[/b]

Giocherai un intero capitolo di Arcs contro due avversari controllati dal computer, [b]Rivale 1[/b] e [b]Rivale 2[/b]. Tu sei il giocatore [b]Tu[/b] e hai l'iniziativa: sarai il primo a giocare.

A ogni passo questo pannello ti spiega cosa sta succedendo, quali regole entrano in gioco e perché ti consiglio una certa scelta. La scelta consigliata è evidenziata in oro: il pulsante in basso a destra, e quando serve anche la carta della tua mano, la carta della Corte o il sistema sulla mappa.

Puoi sempre scegliere diversamente: la partita continuerà con le tue mosse e la guida passerà a consigli generali.

Tocca [b]AVANTI[/b] per leggere la pagina successiva e [b]CONTINUA[/b] quando hai finito. DIARIO mostra la cronaca della partita."""},
{"z": ["mappa"], "vedi": ["1c", "2b", "1g"], "t": """[b]La mappa dell'Orlo.[/b]

Al centro c'è l'Orlo: 6 settori disposti ad anello, ognuno con un [b]portale[/b] e alcuni [b]pianeti[/b]. Questa preparazione si chiama [b]Conflitto[/b]: i settori 3 e 6 sono fuori dal gioco.

I tuoi pezzi, illuminati in oro:
- su [b]1C[/b], pianeta di Materiale, hai una [b]città[/b] e 3 navi;
- su [b]2B[/b], pianeta di Armi, hai uno [b]spazioporto[/b] e 3 navi;
- sul [b]portale 1[/b] hai 2 navi.

Il settore 1 è affollato: su [b]1A[/b] c'è una città di Rivale 2 e su [b]1B[/b] uno spazioporto di Rivale 1. Dovrai difendere la tua città.

Puoi girare e avvicinare la mappa: con il mouse trascina, usa la rotella e il tasto destro; su iPad trascina con un dito, pizzica e ruota con due dita."""},
{"z": ["giocatori"], "t": """[b]Le plance dei giocatori.[/b]

A sinistra ci sono le plance: la tua è la prima. Mostrano il [b]Potere[/b] (tutti partono da 0), le [b]risorse[/b], le città ancora da costruire, la riserva di navi, spazioporti e agenti, e più avanti Trofei, Prigionieri e carte Gilda.

Hai 2 risorse: [b]Materiale[/b] (dal pianeta 1C) e [b]Armi[/b] (dal pianeta 2B). Per ora hai solo [b]2 spazi risorsa aperti[/b]: gli altri sono coperti dalle città. Ogni città che costruisci libera altro spazio.

Le risorse si spendono per avere azioni extra oppure si tengono, perché a fine capitolo contano per le ambizioni."""},
{"z": ["ambizioni"], "t": """[b]Le ambizioni.[/b]

Accanto alla mappa c'è la plancia delle [b]ambizioni[/b]: Magnate, Tiranno, Generale, Custode, Empate. Sono gli obiettivi che danno Potere.

Durante il capitolo chi guida può [b]dichiarare[/b] un'ambizione mettendo un segnalino: il primo vale [b]5/3[/b] (5 Potere al primo, 3 al secondo), il secondo [b]3/2[/b], il terzo [b]2/0[/b]. A fine capitolo si confrontano i giocatori solo nelle ambizioni dichiarate.

Cosa conta per ciascuna:
[b]Magnate[/b]: Materiale e Carburante.
[b]Tiranno[/b]: Prigionieri.
[b]Generale[/b]: Trofei.
[b]Custode[/b]: Reliquie.
[b]Empate[/b]: Psicoenergia.
Contano anche le carte Gilda dello stesso tipo."""},
{"z": ["corte"], "t": """[b]La Corte.[/b]

In alto a destra c'è la [b]Corte[/b], con 4 carte scoperte: [b]Conflitto fra Gilde[/b] (una carta Vox), [b]Empati Leali[/b], [b]Attività Minerarie[/b] e [b]Trafficante di Reliquie[/b] (tre Gilde). Tocca una carta per ingrandirla.

Con l'azione [b]Influenzare[/b] metti i tuoi agenti sulle carte; con [b]Acquisire[/b] prendi una carta su cui hai più agenti di ogni Rivale. Le Gilde restano davanti a te, danno un potere e contano come una risorsa del loro tipo per le ambizioni.

Attenzione: chi acquisisce una carta cattura gli agenti dei Rivali che ci sono sopra, che diventano suoi Prigionieri."""},
{"z": ["mano"], "t": """[b]La tua mano.[/b]

In basso ci sono le tue 6 carte azione: [b]Aggressione 3[/b], [b]Amministrazione 4[/b], [b]Costruzione 3[/b], [b]Mobilitazione 2[/b], [b]Mobilitazione 3[/b] e [b]Mobilitazione 6[/b]. Le carte sono i comandi: quando è il tuo momento tocchi la carta da giocare.

Ogni carta ha un [b]seme[/b] (che stabilisce le azioni), un [b]valore[/b] (il numero) e dei [b]punti azione[/b]. Le carte basse danno più azioni, quelle alte servono a superare le altre.
[i]Amministrazione[/i]: Tassare, Riparare, Influenzare.
[i]Aggressione[/i]: Combattere, Muovere, Acquisire.
[i]Costruzione[/i]: Costruire, Riparare.
[i]Mobilitazione[/i]: Muovere, Influenzare.

Queste 6 carte devono bastarti per tutto il capitolo: non se ne pescano altre."""},
{"z": ["scelte", "alto"], "t": """[b]Le scelte e la barra in alto.[/b]

In basso a destra compare la [b]domanda del momento[/b] con le scelte possibili. Puoi toccare un pulsante oppure, quando la scelta riguarda una carta o un sistema, direttamente la carta o il sistema illuminato.

In alto vedi il capitolo, il round, chi ha l'iniziativa e la carta che guida il round. [b]MENU[/b] apre il regolamento completo, la velocità dell'IA e il salvataggio.

Ora cominciamo: hai l'[b]iniziativa[/b], quindi apri il primo round."""},
]

## I passi del giocatore: domanda attesa (inizio del testo), opzione consigliata (inizio) e spiegazione.
const PASSI := {
0: {"q": "Hai l'iniziativa", "o": "Guida con Amministrazione 4", "z": ["mano"], "t": """[b]Round 1: guidare.[/b]

Chi ha l'iniziativa gioca la [b]carta Guida[/b]: il suo seme diventa il seme del round e il suo valore il numero da superare. Chi guida usa tutti i punti azione della carta.

Ti consiglio [b]Amministrazione 4[/b]: dà 3 azioni tra Tassare, Riparare e Influenzare. Tassando la tua città su 1C ottieni Materiale, che ti servirà più avanti.

Perché proprio questa? I Rivali, per avere tutte le azioni, dovranno rispondere con un'Amministrazione più alta di 4; altrimenti avranno una sola azione. Le tue tre Mobilitazioni restano per i round successivi.

Tocca la carta [b]Amministrazione 4[/b] nella mano (o il pulsante evidenziato)."""},
1: {"q": "Vuoi dichiarare", "o": "Non dichiarare", "t": """[b]Dichiarare un'ambizione?[/b]

Chi guida può dichiarare l'ambizione indicata dal valore della carta: con il 4 sarebbe [b]Generale[/b], che premia chi ha più Trofei, cioè pezzi Rivali distrutti.

Non hai ancora combattuto e non hai Trofei: dichiarare Generale ora regalerebbe il segnalino 5/3 a chi combatterà di più. Inoltre dichiarando il valore della tua Guida scenderebbe a 0 e chiunque potrebbe superarti.

Scegli [b]Non dichiarare[/b]. Dichiarerai quando sarai in vantaggio in un'ambizione."""},
2: {"q": "Amministrazione 4: 3 azioni", "o": "Spendi Materiale", "z": ["giocatori"], "t": """[b]Il Preludio: spendere una risorsa.[/b]

Prima delle azioni della carta c'è il [b]Preludio[/b], in cui puoi spendere risorse per azioni extra. Il [b]Materiale[/b] dà un'azione Costruire o Riparare, anche se la tua carta è di Amministrazione.

Ti consiglio di spenderlo per [b]costruire una seconda città[/b]: aprirà un terzo spazio risorsa e ti darà una città in più da tassare. Il Materiale lo riprenderai subito tassando.

Scegli [b]Spendi Materiale: Costruire o Riparare[/b]."""},
3: {"q": "Quale azione fai con la risorsa", "o": "Costruire", "t": """[b]Quale azione con il Materiale?[/b]

Il Materiale permette Costruire o Riparare. Non hai pezzi danneggiati, quindi scegli [b]Costruire[/b]."""},
4: {"q": "Cosa costruisci", "o": "Città in 1C", "z": ["mappa"], "t": """[b]Costruire una città.[/b]

Puoi costruire su un pianeta dove hai già un pezzo e uno spazio edificio libero, oppure una nave in un tuo spazioporto.

Scegli la [b]città in 1C[/b]. Le città sono preziose: producono una risorsa ogni volta che le tassi, e la città presa dalla plancia libera un terzo spazio risorsa. 1C è protetto dalle tue 3 navi.

Uno spazioporto produrrebbe navi, ma per ora l'economia conta di più. Tocca 1C sulla mappa o il pulsante evidenziato."""},
5: {"q": "Amministrazione 4: 3 azioni", "o": "Influenzare", "z": ["corte"], "t": """[b]Le azioni della carta.[/b]

Il Preludio è finito: ora spendi i 3 punti azione dell'Amministrazione, uno alla volta, nell'ordine che vuoi.

Prima di tassare mettiamo un agente alla Corte con [b]Influenzare[/b]. Gli agenti sulle carte preparano l'azione Acquisire."""},
6: {"q": "Su quale carta della Corte", "o": "Influenza Conflitto fra Gilde", "z": ["corte"], "t": """[b]Influenzare la Corte.[/b]

Metti un agente su [b]Conflitto fra Gilde[/b]. È una carta Vox: quando qualcuno la acquisisce può rubare una carta Gilda a un Rivale.

Un agente da solo non basta per prenderla, ma segna la tua presenza: per acquisirla un Rivale dovrà metterci più agenti di te. Tocca la carta nella Corte o il pulsante evidenziato."""},
7: {"q": "Amministrazione 4: 2 azioni", "o": "Tassare", "t": """[b]Tassare.[/b]

Ti restano 2 azioni. [b]Tassare[/b] dà una risorsa del tipo del pianeta di una tua città (o di una città Rivale in un sistema che controlli, catturando anche un agente)."""},
8: {"q": "Quale città tassi", "o": "Tassa la città Leale in 1C", "z": ["giocatori"], "t": """[b]Tassare la città in 1C.[/b]

Le tue due città sono entrambe su 1C, pianeta di Materiale: tassane una e ottieni 1 [b]Materiale[/b]. Ogni città si può tassare una volta per turno, quindi con la prossima azione tasserai l'altra.

Guarda la tua plancia a sinistra: il Materiale torna al suo posto."""},
9: {"q": "Amministrazione 4: 1 azione", "o": "Tassare", "t": """[b]L'ultima azione.[/b]

Usa l'ultima azione per [b]Tassare[/b] di nuovo: la seconda città su 1C non è ancora stata tassata in questo turno."""},
10: {"q": "Quale città tassi", "o": "Tassa la città Leale in 1C", "t": """[b]Due Materiale.[/b]

Tassa l'altra città su 1C. Ora hai [b]2 Materiale[/b] e 1 Armi, e grazie alla nuova città 3 spazi risorsa. Il Materiale conta per l'ambizione [b]Magnate[/b]: tienilo a mente."""},
11: {"q": "Azioni finite", "o": "Termina il turno", "t": """[b]Fine del turno.[/b]

Hai usato tutte le azioni. Termina il turno: ora tocca ai Rivali [b]seguire[/b] la tua Guida, uno dopo l'altro. Osserva come rispondono: la guida commenterà le loro mosse."""},
31: {"q": "Rivale 1 ha guidato", "o": "Copia scartando coperta Aggressione 3", "z": ["mano", "alto"], "t": """[b]Round 2: seguire.[/b]

Rivale 1 ha guidato con [b]Mobilitazione 5[/b] dichiarando Custode, quindi la sua Guida vale 0. Puoi:
[b]Superare[/b]: una Mobilitazione qualsiasi (2, 3 o 6) ti darebbe tutte le sue azioni;
[b]Cambiare[/b]: una carta di altro seme, 1 azione di quel seme;
[b]Copiare[/b]: una carta coperta, 1 azione Mobilitazione.

Le tue Mobilitazioni sono le carte migliori della mano: la 2 dà 4 azioni ed è perfetta per guidare più avanti. L'[b]Aggressione 3[/b] invece ti serve poco adesso (non hai battaglie da fare).

Ti consiglio di [b]Copiare scartando coperta l'Aggressione 3[/b]: ottieni comunque 1 azione Mobilitazione e conservi le carte forti. Copiare non rivela nemmeno la carta ai Rivali."""},
32: {"q": "Copia: 1 azione Mobilitazione", "o": "Influenzare", "z": ["corte"], "t": """[b]Una sola azione.[/b]

Con la Copia hai 1 azione Mobilitazione: Muovere o Influenzare. Le tue navi sono già al loro posto, quindi [b]Influenzare[/b]."""},
33: {"q": "Su quale carta della Corte", "o": "Influenza Attività Minerarie", "z": ["corte"], "t": """[b]Una Gilda di Materiale.[/b]

[b]Attività Minerarie[/b] è una Gilda di Materiale: se la acquisisci conta come un Materiale in più per Magnate e ti permette di Estrarre Materiale. Rivale 1 ci ha già messo un agente: mettine uno anche tu per pareggiare.

Le Gilde di un tipo che già raccogli rafforzano l'ambizione su cui stai puntando."""},
34: {"q": "Azioni finite", "o": "Termina", "t": """[b]Fine del turno.[/b] Termina il turno: il round è finito e si vedrà chi prende l'iniziativa."""},
44: {"q": "Rivale 2 ha guidato", "o": "Copia scartando coperta Mobilitazione 3", "z": ["mano"], "t": """[b]Round 3: preparare il colpo.[/b]

Rivale 2 guida con [b]Amministrazione 5[/b] e non ha dichiarato. Non hai Amministrazioni per superarlo.

Il piano è questo: [b]sottrarre l'iniziativa[/b] per guidare il prossimo round con la Mobilitazione 2 e dichiarare un'ambizione in cui sei forte. Per farlo ti servono due carte: una per seguire e una da scartare.

Copia scartando coperta la [b]Mobilitazione 3[/b]: ottieni 1 azione Amministrazione. Subito dopo ti verrà chiesto se vuoi sottrarre."""},
45: {"q": "Vuoi sottrarre", "o": "Sottrai l'iniziativa scartando Mobilitazione 6", "z": ["mano"], "t": """[b]Sottrarre l'iniziativa.[/b]

Una volta per round, chi segue può scartare una carta in più a faccia in giù: a fine round prende l'iniziativa, qualunque cosa facciano gli altri.

Scarta la [b]Mobilitazione 6[/b]: dà solo 2 azioni ed è la carta meno utile della mano. In cambio guiderai il prossimo round. Il prezzo è alto (una carta è un turno intero), ma ti permette di dichiarare l'ambizione al momento giusto."""},
46: {"q": "Copia: 1 azione Amministrazione", "o": "Influenzare", "z": ["corte"], "t": """[b]L'azione della Copia.[/b]

Con 1 azione Amministrazione puoi Tassare o Influenzare. Hai già tassato le tue città nel primo round e le risorse sono al sicuro; rinforza la tua presenza alla Corte con [b]Influenzare[/b]."""},
47: {"q": "Su quale carta della Corte", "o": "Influenza Attività Minerarie", "z": ["corte"], "t": """[b]Attività Minerarie.[/b]

Secondo agente su [b]Attività Minerarie[/b]: ora ne hai 2 contro 1 di Rivale 1. Nel prossimo capitolo, con un'Aggressione o una Reliquia, potrai acquisirla e catturare il suo agente."""},
48: {"q": "Azioni finite", "o": "Termina", "t": """[b]Fine del turno.[/b] Termina il turno. Grazie alla carta in più, a fine round l'iniziativa sarà tua."""},
53: {"q": "Hai l'iniziativa", "o": "Guida con Mobilitazione 2", "z": ["mano", "ambizioni"], "t": """[b]Round 4: il momento di dichiarare.[/b]

Hai di nuovo l'iniziativa. Ti restano [b]Costruzione 3[/b] e [b]Mobilitazione 2[/b].

Guida con la [b]Mobilitazione 2[/b]: dà 4 azioni ed è un 2, quindi ti permette di dichiarare [b]Magnate[/b]. Hai 2 Materiale, mentre i Rivali hanno al massimo 1 risorsa tra Materiale e Carburante: sei in testa.

Tieni la Costruzione 3 per l'ultimo round."""},
54: {"q": "Vuoi dichiarare", "o": "Dichiara Magnate", "z": ["ambizioni"], "t": """[b]Dichiarare Magnate.[/b]

Rivale 1 ha già preso il segnalino 5/3 dichiarando Custode; il prossimo disponibile vale [b]3/2[/b]. Dichiarando Magnate, a fine capitolo chi ha più Materiale e Carburante prende 3 Potere e il secondo 2.

La tua Guida scenderà a 0, quindi i Rivali potranno superarti con qualsiasi Mobilitazione: è il prezzo della dichiarazione. Ma il capitolo è quasi finito e loro hanno poche carte.

Scegli [b]Dichiara Magnate[/b]."""},
55: {"q": "Mobilitazione 2: 4 azioni", "o": "Influenzare", "z": ["corte"], "t": """[b]Quattro azioni alla Corte.[/b]

Ora hai 4 azioni Mobilitazione. Non conviene spendere il Materiale: ti serve per vincere Magnate.

Usiamo le azioni per [b]Influenzare[/b]: gli agenti alla Corte preparano gli acquisti del prossimo capitolo, quando avrai nuove carte."""},
56: {"q": "Su quale carta della Corte", "o": "Influenza Attività Minerarie", "z": ["corte"], "t": """[b]Rafforzare Attività Minerarie.[/b]

Terzo agente su [b]Attività Minerarie[/b]. Più agenti hai, più è difficile per un Rivale superarti; e se un Rivale la acquisisse lo stesso, i tuoi agenti diventerebbero suoi Prigionieri (punti Tiranno per lui). È un investimento con un rischio: tienilo d'occhio."""},
57: {"q": "Mobilitazione 2: 3 azioni", "o": "Influenzare", "t": """Ti restano 3 azioni: ancora [b]Influenzare[/b]."""},
58: {"q": "Su quale carta della Corte", "o": "Influenza Attività Minerarie", "z": ["corte"], "t": """[b]Quarto agente.[/b] Ancora [b]Attività Minerarie[/b]: con 4 agenti contro 1 la carta è praticamente tua per il prossimo capitolo."""},
59: {"q": "Mobilitazione 2: 2 azioni", "o": "Influenzare", "t": """Ti restano 2 azioni: [b]Influenzare[/b] ancora, questa volta su un'altra carta."""},
60: {"q": "Su quale carta della Corte", "o": "Influenza Trafficante di Reliquie", "z": ["corte"], "t": """[b]Contendere a Rivale 1.[/b]

[b]Trafficante di Reliquie[/b] è una Gilda di Reliquie: per Rivale 1, che ha dichiarato Custode, sarebbe un punto in più. Lui ha già un agente sopra.

Mettendo i tuoi agenti gli rendi più difficile acquisirla: è un modo di difendersi dalle ambizioni dei Rivali."""},
61: {"q": "Mobilitazione 2: 1 azione", "o": "Influenzare", "t": """L'ultima azione: [b]Influenzare[/b]."""},
62: {"q": "Su quale carta della Corte", "o": "Influenza Trafficante di Reliquie", "z": ["corte"], "t": """[b]Secondo agente sul Trafficante.[/b] Ora hai 2 agenti contro 1: Rivale 1 non potrà acquisirlo senza investire altre due azioni."""},
63: {"q": "Azioni finite", "o": "Termina", "t": """[b]Fine del turno.[/b] Termina il turno e guarda come rispondono i Rivali alla tua Guida che vale 0."""},
82: {"q": "Rivale 2 ha guidato", "o": "Copia scartando coperta Costruzione 3", "z": ["mano"], "t": """[b]Round 5: l'ultima carta.[/b]

Rivale 2 guida con [b]Mobilitazione 4[/b]. Ti resta solo la [b]Costruzione 3[/b]: puoi Cambiare (1 azione Costruzione) o Copiare (1 azione Mobilitazione).

Pensa alla difesa: su 1C hai le tue due città e 3 navi, ma Rivale 2 ha una città su 1A e Rivale 1 uno spazioporto su 1B, nello stesso settore. Le 2 navi sul portale 1 sarebbero più utili su 1C.

[b]Copia[/b] scartando la Costruzione 3, per avere un'azione Muovere."""},
83: {"q": "Copia: 1 azione Mobilitazione", "o": "Muovere", "z": ["mappa"], "t": """[b]Muovere.[/b]

Scegli [b]Muovere[/b]. Un'azione Muovere sposta quante navi vuoi da un sistema a uno adiacente; il pianeta 1C è adiacente al portale 1."""},
84: {"q": "Da quale sistema muovi", "o": "Muovi da portale 1", "z": ["mappa"], "t": """[b]Da dove.[/b]

Muovi dal [b]portale 1[/b], dove hai 2 navi. Tocca il portale illuminato sulla mappa o il pulsante."""},
85: {"q": "Verso quale sistema", "o": "Verso 1C", "z": ["mappa"], "t": """[b]Verso dove.[/b]

Dal portale 1 puoi raggiungere i pianeti 1A, 1B e 1C e i portali vicini. Scegli [b]1C[/b]: con 5 navi integre la tua città sarà ben difesa. Ricorda che chi controlla un sistema (più navi integre di ogni Rivale) può tassare le città Rivali lì e catturare agenti."""},
86: {"q": "Quante navi", "o": "2 navi", "t": """[b]Quante navi.[/b] Sposta entrambe le navi: [b]2 navi[/b]."""},
87: {"q": "Azioni finite", "o": "Termina il turno", "t": """[b]Fine del capitolo.[/b]

Hai giocato l'ultima carta. Termina il turno: nessuno ha più carte, quindi il capitolo finisce e si calcola il Potere delle ambizioni dichiarate (Custode, Magnate e Generale)."""},
}

## Le scelte dei Rivali nella partita preparata (testo dell'opzione): così la partita è identica su ogni
## dispositivo, anche dove l'IA avrebbe meno tempo per pensare.
const IA_FORZATE := {
12: "Cambia con Costruzione 5", 13: "Sottrai l'iniziativa scartando Aggressione 5", 14: "Costruire", 15: "Città in 2C",
16: "Termina il turno", 17: "Cambia con Aggressione 4", 18: "Termina il turno", 19: "Guida con Mobilitazione 5",
20: "Dichiara Custode", 21: "Influenzare", 22: "Influenza Attività Minerarie", 23: "Influenzare",
24: "Influenza Trafficante di Reliquie", 25: "Termina il turno", 26: "Cambia con Costruzione 6",
27: "Sottrai l'iniziativa scartando Aggressione 6", 28: "Costruire", 29: "Città in 1A", 30: "Termina il turno",
35: "Guida con Amministrazione 5", 36: "Non dichiarare", 37: "Tassare", 38: "Tassa la città Leale in 1A", 39: "Influenzare",
40: "Influenza Empati Leali", 41: "Tassare", 42: "Tassa la città Leale in 1A", 43: "Termina il turno",
49: "Cambia con Costruzione 4", 50: "Costruire", 51: "Nave in 1B", 52: "Termina il turno",
64: "Cambia con Amministrazione 2", 65: "Sottrai l'iniziativa scartando Costruzione 2", 66: "Tassare",
67: "Tassa la città Leale in 2C", 68: "Termina il turno", 69: "Copia scartando coperta Aggressione 2", 70: "Influenzare",
71: "Influenza Empati Leali", 72: "Termina il turno", 73: "Guida con Mobilitazione 4", 74: "Dichiara Generale",
75: "Influenzare", 76: "Influenza Empati Leali", 77: "Influenzare", 78: "Influenza Empati Leali", 79: "Influenzare",
80: "Influenza Empati Leali", 81: "Termina il turno",
}

## Commenti alle mosse dei Rivali: si mostrano dopo la decisione indicata, e la partita aspetta CONTINUA.
const NOTE := {
13: {"z": ["alto"], "t": """[b]Rivale 1 ha Cambiato e sottratto l'iniziativa.[/b]

Rivale 1 non aveva un'Amministrazione più alta di 4, così ha [b]Cambiato[/b] con Costruzione 5: una sola azione, ma di Costruzione.

Poi ha [b]sottratto l'iniziativa[/b] scartando una carta in più a faccia in giù: a fine round guiderà lui. Solo un giocatore per round può farlo, quindi Rivale 2 non potrà più sottrarla in questo round."""},
15: {"z": ["mappa"], "vedi": ["2c"], "t": """[b]Rivale 1 costruisce.[/b]

Con la sua unica azione Rivale 1 costruisce una seconda città in [b]2C[/b], un pianeta di Reliquie: punta all'ambizione Custode."""},
18: {"z": ["alto"], "t": """[b]Fine del primo round.[/b]

Rivale 2 ha Cambiato con Aggressione 4, ma non aveva nulla di utile da fare e ha chiuso il turno.

A fine round l'iniziativa va a chi l'ha [b]sottratta[/b]; se nessuno lo fa, a chi ha [b]Superato[/b] con il valore più alto; altrimenti resta a chi ce l'ha. Qui l'ha sottratta Rivale 1: ora guida lui."""},
20: {"z": ["ambizioni"], "t": """[b]Rivale 1 dichiara Custode.[/b]

Rivale 1 guida con Mobilitazione 5 e dichiara [b]Custode[/b] (Reliquie) prendendo il segnalino più ricco, 5/3. Ha già una Reliquia e una città su un pianeta di Reliquie: è in testa.

Dichiarando, la sua Guida vale [b]0[/b]: chiunque giochi una Mobilitazione lo supererà. Il prossimo segnalino disponibile vale 3/2."""},
24: {"z": ["corte"], "t": """[b]Rivale 1 alla Corte.[/b]

Rivale 1 influenza [b]Attività Minerarie[/b] e [b]Trafficante di Reliquie[/b]: il Trafficante gli darebbe Reliquie per Custode."""},
27: {"z": ["alto"], "t": """[b]Rivale 2 sottrae l'iniziativa.[/b]

Rivale 2 ha Cambiato con Costruzione 6 e ha [b]sottratto[/b] l'iniziativa scartando un'altra carta: nel prossimo round guiderà lui. Ora tocca a te seguire."""},
29: {"z": ["mappa"], "vedi": ["1a"], "t": """[b]Una città Rivale nel tuo settore.[/b]

Rivale 2 costruisce una seconda città su [b]1A[/b], nel settore 1, vicino alla tua 1C. Le città Rivali vicine sono una minaccia ma anche un'opportunità: chi controlla il sistema può tassarle e catturare agenti."""},
42: {"z": ["giocatori"], "t": """[b]Rivale 2 tassa.[/b]

Rivale 2 tassa due volte le sue città su 1A (Armi) e mette un agente su [b]Empati Leali[/b]. Le Armi non contano per nessuna ambizione, ma permettono di combattere nel Preludio."""},
51: {"z": ["mappa"], "vedi": ["1b"], "t": """[b]Rivale 1 costruisce una nave.[/b]

Rivale 1 Cambia con Costruzione 4 e costruisce una nave al suo spazioporto su [b]1B[/b]. Gli spazioporti producono una nave per turno: il settore 1 si sta riempiendo di navi Rivali."""},
52: {"z": ["alto"], "t": """[b]L'iniziativa è tua.[/b]

Nessuno ha Superato Rivale 2, ma tu hai sottratto l'iniziativa: nel prossimo round guiderai tu."""},
65: {"z": ["alto"], "t": """[b]Rivale 1 risponde.[/b]

La tua Guida valeva 0, ma Rivale 1 non aveva Mobilitazioni: ha Cambiato con Amministrazione 2 e ha sottratto di nuovo l'iniziativa, scartando la sua ultima carta."""},
67: {"z": ["giocatori"], "t": """[b]Rivale 1 rafforza Custode.[/b]

Rivale 1 tassa la sua città su 2C e prende una seconda [b]Reliquia[/b]: ora è saldamente primo in Custode."""},
72: {"z": ["alto"], "t": """[b]Mano vuota.[/b]

Rivale 2 ha Copiato e influenzato Empati Leali. L'iniziativa sarebbe di Rivale 1, ma non ha più carte: deve [b]passarla[/b] al giocatore successivo, Rivale 2."""},
74: {"z": ["ambizioni"], "t": """[b]Rivale 2 dichiara Generale.[/b]

Rivale 2 guida con Mobilitazione 4 e dichiara [b]Generale[/b] con l'ultimo segnalino, 2/0. Nessuno ha Trofei: se nessuno combatterà prima della fine del capitolo, Generale non darà Potere a nessuno."""},
80: {"z": ["corte"], "t": """[b]Rivale 2 alla Corte.[/b]

Rivale 2 mette altri tre agenti su [b]Empati Leali[/b], una Gilda Leale di Psicoenergia: le Gilde Leali permettono di spendere qualsiasi risorsa come quella del loro tipo."""},
}

## Fine del capitolo guidato.
const FINE := """[b]Il primo capitolo è finito.[/b]

Ecco il calcolo del Potere:
[b]Magnate[/b] (3/2): tu hai 2 Materiale e sei primo, 3 Potere; Rivale 1 è secondo con il suo Carburante, 2 Potere.
[b]Custode[/b] (5/3): Rivale 1 ha 2 Reliquie ed è l'unico, 5 Potere; nessun secondo.
[b]Generale[/b] (2/0): nessuno ha Trofei, nessun Potere.

Rivale 1 è in testa: ha dichiarato presto un'ambizione in cui era forte. È la lezione più importante di Arcs: [b]dichiara dove puoi vincere[/b], e fallo presto per prendere i segnalini più ricchi.

Dopo il calcolo uno dei segnalini si gira sul lato più ricco e si distribuiscono 6 nuove carte. I tuoi agenti restano sulla Corte: con un'Aggressione potrai acquisire Attività Minerarie.

Da qui la guida continua con [b]consigli[/b]: la scelta evidenziata è quella che l'IA giudica migliore, con una spiegazione generale. Puoi giocare fino alla fine della partita."""

## Quando scegli diversamente dalla guida.
const DEVIAZIONE := """[b]Hai preso un'altra strada.[/b]

Hai fatto una scelta diversa da quella preparata: va benissimo, la partita continua con le tue mosse.

Da qui in poi la guida ti dà [b]consigli[/b]: evidenzia la scelta che l'IA giudica migliore e spiega le regole che entrano in gioco. Il regolamento completo è sempre nel MENU."""

## Note di regole che si mostrano la prima volta che qualcosa accade (modalità consigli).
const EVENTI := [
["sottrae l'iniziativa", "[b]Sottrarre l'iniziativa.[/b] Chi segue può scartare una carta in più a faccia in giù: a fine round prende l'iniziativa. Una sola volta per round."],
["dichiara l'ambizione", "[b]Un'ambizione dichiarata.[/b] Il segnalino sulla plancia delle ambizioni dice quanto Potere andrà al primo e al secondo a fine capitolo. La Guida di chi dichiara vale 0."],
["combatte contro", "[b]Una battaglia.[/b] L'attaccante tira un dado per nave integra: Incursione (sicuri), Assalto (forti ma con colpi a se stessi) e Razzia (edifici e chiavi per rubare). I pezzi distrutti diventano Trofei."],
["intercetta", "[b]Intercettazione.[/b] Una faccia di intercettazione fa rispondere ogni nave integra del difensore con 1 colpo all'attaccante."],
["Reca Oltraggio", "[b]Oltraggio.[/b] Chi perde una città scarta le risorse e le Gilde di quel tipo e non potrà più spenderlo nel Preludio."],
["acquisisce", "[b]Acquisire.[/b] Chi ha più agenti di ogni Rivale su una carta della Corte la prende; gli agenti Rivali sulla carta diventano suoi Prigionieri."],
["Fine del capitolo", "[b]Fine del capitolo.[/b] Per ogni ambizione dichiarata: il primo prende il valore alto dei segnalini (più il bonus delle città), il secondo quello basso. Pareggio per il primo posto: i pari merito prendono il valore basso."],
["Soggioga la Corte", "[b]Soggiogare la Corte.[/b] Chi distrugge una città può prendere una carta della Corte con agenti del difensore; quegli agenti diventano suoi Trofei."],
["cattura", "[b]Prigionieri.[/b] Gli agenti catturati contano per Tiranno; tornano ai proprietari quando chi li tiene prende Potere da Tiranno."],
]

## Consiglio generale per una decisione (modalità consigli), in base al tipo di domanda.
static func consiglio(a: Dictionary, idx: int) -> String:
	var ops: Array = a.get("opzioni", [])
	var scelta := str(ops[idx].get("t", "")) if idx >= 0 and idx < ops.size() else ""
	var testa := "[b]Consiglio:[/b] %s.\n\n" % scelta if scelta != "" else ""
	var tipo := str(a.get("tipo", ""))
	var t := str(a.get("testo", ""))
	match tipo:
		"guida":
			return testa + "Chi guida sceglie il seme del round e usa tutti i punti azione della carta. Le carte basse danno più azioni; il valore indica l'ambizione che puoi dichiarare (2 Magnate, 3 Tiranno, 4 Generale, 5 Custode, 6 Empate, 7 qualsiasi). Guida con un seme che i Rivali hanno poco: dovranno accontentarsi di 1 azione."
		"segui":
			return testa + "[b]Superare[/b] (stesso seme, valore più alto) dà tutte le azioni della carta; [b]Cambiare[/b] (altro seme) dà 1 azione di quel seme; [b]Copiare[/b] (carta coperta) dà 1 azione del seme della Guida. Conserva le carte forti per guidare e scarta quelle che non ti servono."
		"sottrai":
			return testa + "Sottrarre costa una carta in più ma ti dà l'iniziativa nel prossimo round. Conviene quando guidare ti permette di dichiarare un'ambizione decisiva o quando restano pochi round."
		"dichiara":
			return testa + "Dichiara solo un'ambizione in cui sei in testa o che puoi vincere entro la fine del capitolo, ricordando che la tua Guida scenderà a 0. Guarda le plance dei Rivali: chi ha più risorse, Trofei o Prigionieri di quel tipo?"
		"turno":
			if t.begins_with("Azioni finite"):
				return testa + "Hai usato tutte le azioni: termina il turno."
			return testa + "Nel [b]Preludio[/b] puoi spendere risorse per azioni extra (Materiale: Costruire o Riparare; Carburante: Muovere; Armi: Combattere; Reliquie: Acquisire; Psicoenergia: un'azione del seme Guida). Poi spendi i punti azione, uno alla volta. Ricorda che le risorse tenute contano per le ambizioni."
		"azione":
			return testa + "Scegli quale azione fare con la risorsa appena spesa."
		"corte":
			return testa + "Influenzare mette un agente su una carta; Acquisire prende una carta su cui hai più agenti di ogni Rivale, catturando i loro agenti. Le Gilde del tipo dell'ambizione che insegui valgono doppio."
		"sistema":
			return testa + "Il sistema consigliato è illuminato sulla mappa: puoi toccarlo direttamente. Ricorda il controllo: più navi integre di ogni Rivale ti permettono di tassare le loro città e fermano la loro Fionda."
		"quante":
			return testa + "Lascia abbastanza navi integre a difesa delle tue città: chi controlla un sistema può tassarle e catturarti agenti."
		"dadi":
			return testa + "Un dado per nave integra. Incursione colpisce circa una volta su due senza rischi; Assalto colpisce di più ma ti danneggia; Razzia colpisce gli edifici e dà chiavi per rubare risorse e Gilde."
		"giocatore":
			return testa + "Scegli chi attaccare: conviene il Rivale più debole nel sistema, o quello di cui vuoi distruggere città e spazioporti."
		"risorsa":
			return testa + "Tieni le risorse che contano per le ambizioni dichiarate; le Armi non contano per nessuna ambizione."
		"mulligan":
			return testa + "Puoi cambiare la mano iniziale: tienila se ha carte basse (molte azioni) e semi vari."
	return testa + "La scelta evidenziata è quella che l'IA giudica migliore in questa situazione."
