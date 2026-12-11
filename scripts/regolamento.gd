class_name Regolamento
extends RefCounted
## Il regolamento completo, leggibile dentro il gioco: gioco base, Leader e Lore, la Corte e la
## campagna «L'Orlo Infestato». Ogni capitolo ha una sezione, un titolo e un testo BBCode;
## i paragrafi sono separati da una riga vuota (servono per dividere il testo in pagine).
## Leader, Lore e carte della Corte si generano dai dati del gioco, così restano sempre allineati.

const SEZIONI := ["IL GIOCO BASE", "LE AZIONI E IL COMBATTIMENTO", "ESPANSIONI E CORTE", "LA CAMPAGNA"]

const CAPITOLI := [
# ======================================================================== IL GIOCO BASE
{"sez": 0, "titolo": "Benvenuto nell'Orlo", "testo": """In [b]Arcs[/b] guidi una società spaziale ai margini della galassia, l'[b]Orlo[/b]. Con navi, città e spazioporti ti contendi pianeti e risorse, mandi i tuoi agenti alla [b]Corte[/b] per ottenere l'appoggio delle Gilde e soprattutto cerchi di soddisfare le [b]ambizioni[/b], gli obiettivi comuni che danno [b]Potere[/b].

[b]Come si vince.[/b] Alla fine di ogni capitolo si controlla il Potere. Se qualcuno ha raggiunto la soglia la partita finisce e vince chi ha più Potere: [b]33[/b] Potere con 2 giocatori, [b]30[/b] con 3, [b]27[/b] con 4. Se nessuno la raggiunge, la partita finisce comunque alla fine del [b]5° capitolo[/b] e vince chi ha più Potere. In caso di parità vince chi viene prima nell'ordine di turno a partire da chi ha l'iniziativa.

[b]Il cuore del gioco.[/b] Ogni capitolo è fatto di round. In ogni round chi ha l'[b]iniziativa[/b] gioca una carta azione (la [b]Guida[/b]) e gli altri la seguono come in un gioco di prese. Le carte danno azioni: muovere, combattere, costruire, tassare, influenzare la Corte. Chi guida può anche [b]dichiarare un'ambizione[/b]: da quel momento, a fine capitolo, chi primeggia in quell'ambizione ottiene Potere.

[b]Il segreto di Arcs.[/b] Le ambizioni sono dichiarate dai giocatori stessi, e per dichiararle bisogna sacrificare la forza della propria carta. Dichiara quando sei in vantaggio o quando puoi arrivarci prima della fine del capitolo, e tieni d'occhio le ambizioni che i Rivali stanno costruendo.

[b]Questo regolamento.[/b] I capitoli seguono l'ordine di gioco. Le parole in grassetto sono i termini che trovi sulle carte e nel diario della partita. Le parti dedicate a Leader e Lore, alla Corte e alla campagna si leggono solo se usi quelle regole. Per imparare giocando scegli [b]PARTITA GUIDATA[/b] nel menu principale."""},

{"sez": 0, "titolo": "I componenti", "testo": """[b]La mappa.[/b] L'Orlo è diviso in [b]6 settori[/b] (numerati da 1 a 6) disposti ad anello. Ogni settore ha un [b]portale[/b] e due o tre [b]pianeti[/b] (per esempio 1A, 1B, 1C). Portali e pianeti sono i [b]sistemi[/b]: tutti i pezzi stanno nei sistemi.

[b]I pianeti.[/b] Ogni pianeta è di un tipo di risorsa: [b]Materiale[/b], [b]Carburante[/b], [b]Armi[/b], [b]Reliquie[/b] o [b]Psicoenergia[/b]. Ogni pianeta ha da 1 a 3 [b]spazi edificio[/b], dove si costruiscono città e spazioporti. I portali non hanno spazi edificio.

[b]I tuoi pezzi.[/b] Ogni giocatore ha 15 [b]navi[/b], 5 [b]città[/b], 5 [b]spazioporti[/b] e 10 [b]agenti[/b]. Navi ed edifici possono essere [b]integri[/b] o [b]danneggiati[/b] (nella mappa 3D i pezzi danneggiati sono inclinati). Città e spazioporti sono gli [b]edifici[/b].

[b]Le carte azione.[/b] Quattro semi: [b]Amministrazione[/b], [b]Aggressione[/b], [b]Costruzione[/b] e [b]Mobilitazione[/b], con valori da 1 a 7. Con 2 o 3 giocatori si tolgono gli 1 e i 7.

[b]La Corte.[/b] Un mazzo di 31 carte: 25 [b]Gilde[/b], che restano davanti a chi le acquisisce e danno poteri permanenti, e 6 carte [b]Vox[/b], che hanno un effetto immediato. Nella Corte sono scoperte 4 carte (3 con 2 giocatori).

[b]Le ambizioni.[/b] La plancia delle ambizioni ha cinque riquadri ([b]Magnate[/b], [b]Tiranno[/b], [b]Generale[/b], [b]Custode[/b], [b]Empate[/b]) e tre [b]segnalini ambizione[/b]: 5/3, 3/2 e 2/0 Potere. Alla fine di ogni capitolo uno dei segnalini viene girato sul lato più ricco (9/4, 6/3, 4/2), cominciando dal più piccolo.

[b]I dadi.[/b] Tre tipi di dadi da combattimento: [b]Incursione[/b], [b]Assalto[/b] e [b]Razzia[/b]. Le loro facce sono spiegate nel capitolo sul combattimento."""},

{"sez": 0, "titolo": "La mappa e i movimenti", "testo": """[b]Adiacenze.[/b] Ogni pianeta è adiacente al portale del suo settore. Dentro un settore i pianeti sono in fila: A tocca B e B tocca C. I portali sono adiacenti tra loro lungo l'anello: il portale 1 tocca il 2 e il 6, il 2 tocca l'1 e il 3, e così via. Due confini sottili uniscono anche settori vicini: il pianeta 2C tocca il 3A e il 5C tocca il 6A. Tutti gli altri confini tra settori sono crepe che non si attraversano.

[b]Settori fuori dal gioco.[/b] A seconda della preparazione alcuni settori non si usano: sulla mappa sono scuriti con la scritta FUORI DAL GIOCO e nei loro sistemi non si entra. L'anello non si spezza: i due portali che confinano con il settore escluso diventano adiacenti tra loro.

[b]La Fionda.[/b] Le navi che partono da un sistema con un tuo spazioporto possono viaggiare lontano: attraversano i portali uno dopo l'altro finché il portale non è controllato da un Rivale, e possono fermarsi in qualsiasi sistema raggiunto (anche un pianeta di un settore lontano). È il modo più rapido per portare una flotta dall'altra parte dell'Orlo.

[b]Nella versione digitale.[/b] Quando scegli dove muovere, i sistemi possibili si illuminano d'oro sulla mappa: tocca o clicca un sistema illuminato oppure il pulsante con il suo nome."""},

{"sez": 0, "titolo": "La plancia del giocatore", "testo": """La tua plancia (a sinistra dello schermo) riassume tutto ciò che possiedi.

[b]Spazi risorsa.[/b] Hai 6 spazi risorsa, ma all'inizio solo [b]2 sono aperti[/b]: gli altri sono coperti dalle città. Ogni volta che costruisci una città la prendi dalla plancia, da sinistra a destra: la 1ª città apre un terzo spazio, la 2ª un quarto, la 3ª ne apre altri due (in tutto 6). Se una città torna sulla plancia richiude gli spazi, cominciando da destra, e le risorse in eccesso si perdono.

[b]Bonus delle città.[/b] La 4ª e la 5ª città scoprono i bonus [b]+2[/b] e [b]+5[/b]: ogni volta che sei [b]primo da solo[/b] in un'ambizione ottieni 2 Potere in più (con la 4ª città scoperta) o 5 in più (con entrambe).

[b]Riserva.[/b] Navi, spazioporti e agenti non ancora in gioco sono la tua riserva: non puoi costruire ciò che hai finito.

[b]Oltraggio.[/b] Sulla plancia ci sono cinque spazi Oltraggio, uno per tipo di risorsa. Quando Rechi Oltraggio di un tipo vi metti un tuo agente: da quel momento non puoi più spendere quel tipo di risorsa nel Preludio.

[b]Trofei e Prigionieri.[/b] I pezzi Rivali che distruggi diventano tuoi [b]Trofei[/b]; gli agenti Rivali che catturi diventano tuoi [b]Prigionieri[/b]. Contano per le ambizioni Generale e Tiranno.

[b]Le carte davanti a te.[/b] Le carte Gilda acquisite alla Corte restano davanti a te, sotto la plancia. Il loro tipo di risorsa conta per le ambizioni come una risorsa in più di quel tipo."""},

{"sez": 0, "titolo": "Preparazione", "testo": """[b]1. Scegli la preparazione.[/b] Ogni numero di giocatori ha alcune carte preparazione, che indicano i settori fuori dal gioco e le posizioni di partenza A, B e C di ciascun giocatore. Nel menu puoi sceglierne una o lasciarla al caso.

[b]2. Posizioni di partenza.[/b] Ogni giocatore mette: in [b]A[/b] una città e 3 navi; in [b]B[/b] uno spazioporto e 3 navi; in [b]C[/b] 2 navi (C è sempre un portale).

[b]3. Risorse iniziali.[/b] Ogni giocatore prende 1 risorsa del tipo del pianeta A e 1 del tipo del pianeta B.

[b]4. Iniziativa.[/b] Un giocatore a caso riceve l'[b]iniziativa[/b]: sarà il primo a guidare.

[b]5. La Corte.[/b] Si mescolano le 31 carte e se ne scoprono 4 (3 con 2 giocatori).

[b]6. Le carte azione.[/b] Si mescola il mazzo (senza gli 1 e i 7 con 2 o 3 giocatori) e se ne danno [b]6 a testa[/b]. Si ridistribuiscono all'inizio di ogni capitolo.

[b]Le preparazioni disponibili.[/b] Con 2 giocatori: Frontiere, Origini, Confini 1 e Confini 2. Con 3 giocatori: Frontiere, Origini, Conflitto e Confini. Con 4 giocatori: Frontiere e Confini 1, 2 e 3.

[b]Leader e Lore.[/b] Se giochi con Leader e Lore, prima del piazzamento si fa il draft (vedi il capitolo dedicato): il Leader può cambiare le risorse e i pezzi di partenza."""},

{"sez": 0, "titolo": "Capitoli e round", "testo": """La partita dura fino a [b]5 capitoli[/b]. Ogni capitolo comincia distribuendo 6 carte azione a testa e finisce quando i giocatori hanno esaurito le carte (o tutti passano). A quel punto si calcola il Potere delle ambizioni dichiarate.

[b]Il round.[/b] Ogni capitolo è fatto di più round. In un round:
1. Chi ha l'iniziativa [b]guida[/b]: gioca una carta scoperta (o passa l'iniziativa) e svolge il suo turno.
2. Gli altri, in ordine di turno, [b]seguono[/b] giocando una carta e svolgono il loro turno.
3. A fine round si stabilisce chi ha l'iniziativa per il round successivo.

[b]Il turno di un giocatore.[/b] Prima c'è il [b]Preludio[/b], in cui si possono spendere risorse e usare effetti delle carte; poi si spendono i [b]punti azione[/b] della carta, un'azione alla volta, nell'ordine che si preferisce.

[b]Mano vuota.[/b] Chi non ha più carte non gioca. Se chi ha l'iniziativa non ha più carte deve passarla. Quando nessuno ha più carte, o tutti hanno passato di seguito, il capitolo finisce."""},

{"sez": 0, "titolo": "Le carte azione", "testo": """Ogni carta ha un [b]seme[/b], un [b]valore[/b] (il numero grande) e dei [b]punti azione[/b] (le icone). Più il valore è basso, più punti azione dà la carta: le carte basse sono forti per agire, quelle alte sono forti per superare e prendere l'iniziativa.

[b]Le azioni di ogni seme.[/b]
[i]Amministrazione[/i]: Tassare, Riparare, Influenzare.
[i]Aggressione[/i]: Combattere, Muovere, Acquisire.
[i]Costruzione[/i]: Costruire, Riparare.
[i]Mobilitazione[/i]: Muovere, Influenzare.

[b]Punti azione per valore[/b] (dal 1 al 7).
[i]Amministrazione[/i]: 4, 4, 3, 3, 3, 2, 1.
[i]Aggressione[/i]: 3, 3, 2, 2, 2, 2, 1.
[i]Costruzione[/i]: 4, 4, 3, 3, 2, 2, 1.
[i]Mobilitazione[/i]: 4, 4, 3, 3, 2, 2, 1.

[b]Valore e ambizione.[/b] Il valore della carta indica anche quale ambizione puoi dichiarare guidando con essa: 2 [b]Magnate[/b], 3 [b]Tiranno[/b], 4 [b]Generale[/b], 5 [b]Custode[/b], 6 [b]Empate[/b], 7 una qualsiasi. Con l'1 non si dichiara.

[b]Nella versione digitale.[/b] Le carte della tua mano sono in basso: quando è il tuo momento tocca o clicca la carta da giocare. Il pulsante corrispondente riassume quante azioni ottieni e quali."""},

{"sez": 0, "titolo": "Guidare", "testo": """Chi ha l'[b]iniziativa[/b] apre il round. Ha due possibilità.

[b]Guidare con una carta.[/b] Gioca una carta scoperta: è la [b]Guida[/b]. Il suo seme stabilisce il seme del round, il suo valore è il numero da superare. Chi guida ottiene tutti i punti azione della carta e può usarli per qualsiasi azione del seme.

[b]Passare l'iniziativa.[/b] Invece di guidare può dare l'iniziativa al giocatore successivo, senza giocare. È una scelta rara: si usa quando non si vuole rivelare nulla o quando la mano è pessima. Chi ha l'iniziativa e nessuna carta in mano deve passarla.

[b]Perché guidare conta.[/b] Chi guida sceglie il seme: gli altri dovranno superarlo nello stesso seme per ottenere tutte le azioni, altrimenti ne avranno una sola. Guidare con un seme che i Rivali non hanno li costringe ad azioni deboli. Solo chi guida può [b]dichiarare un'ambizione[/b] (salvo effetti di carte)."""},

{"sez": 0, "titolo": "Seguire: Superare, Cambiare, Copiare", "testo": """Dopo la Guida, ogni altro giocatore in ordine di turno sceglie come seguire.

[b]Superare.[/b] Giochi scoperta una carta [b]dello stesso seme[/b] della Guida con [b]valore più alto[/b]. Ottieni tutti i punti azione della tua carta, per le azioni del seme. Chi supera col valore più alto può prendere l'iniziativa a fine round.

[b]Cambiare.[/b] Giochi scoperta una carta [b]di un altro seme[/b] (o dello stesso seme ma più bassa). Ottieni [b]1 sola azione[/b], scelta tra quelle del seme della tua carta. Serve quando ti manca il seme della Guida ma ti serve un'azione precisa.

[b]Copiare.[/b] Giochi una carta [b]coperta[/b], qualsiasi. Ottieni [b]1 azione del seme della Guida[/b]. La carta coperta non rivela nulla: si usa per liberarsi di una carta inutile restando nel gioco.

[b]Il valore della Guida.[/b] Se chi guida dichiara un'ambizione, il valore della Guida diventa [b]0[/b]: in quel round qualsiasi carta dello stesso seme la supera. Per questo dichiarare apre la porta ai Rivali.

[b]Nella versione digitale.[/b] Le carte della tua mano che puoi giocare si illuminano; il pulsante della scelta dice se Superi, Cambi o Copi e quante azioni ottieni."""},

{"sez": 0, "titolo": "Sottrarre l'iniziativa", "testo": """Una volta per round, chi segue può [b]sottrarre l'iniziativa[/b]: oltre alla carta con cui segue, scarta [b]una carta in più coperta[/b]. A fine round l'iniziativa passa a lui, qualunque cosa abbiano fatto gli altri.

[b]Superare con un 7.[/b] Chi supera con un 7 sottrae l'iniziativa senza scartare la carta in più.

[b]Il prezzo.[/b] Una carta è un turno intero perso: sottrarre conviene quando guidare il prossimo round ti permette di dichiarare un'ambizione decisiva o di imporre un seme che i Rivali non hanno. Solo un giocatore per round può sottrarre: il primo che lo fa chiude la possibilità agli altri.

[b]Nella versione digitale.[/b] Dopo aver scelto come seguire, se puoi sottrarre ti viene chiesto se vuoi farlo e con quale carta; puoi anche toccare la carta da scartare."""},

{"sez": 0, "titolo": "Dichiarare un'ambizione", "testo": """Chi guida, prima di svolgere le azioni, può [b]dichiarare un'ambizione[/b]: mette il segnalino ambizione più ricco ancora libero sul riquadro dell'ambizione corrispondente al [b]valore della sua carta[/b] (2 Magnate, 3 Tiranno, 4 Generale, 5 Custode, 6 Empate, 7 qualsiasi). Si può dichiarare una sola ambizione per round.

[b]Il costo.[/b] Dichiarando, il valore della Guida diventa 0: tutti i Rivali possono superarti con qualsiasi carta del seme, ottenendo tutte le azioni e magari l'iniziativa.

[b]I segnalini.[/b] Ci sono tre segnalini per capitolo: il primo dichiarato vale 5/3 (primo posto / secondo posto), il secondo 3/2, il terzo 2/0. Quando sono finiti non si dichiara più fino al capitolo successivo. Più segnalini sulla stessa ambizione si sommano.

[b]Le cinque ambizioni.[/b]
[b]Magnate[/b]: Materiale e Carburante.
[b]Tiranno[/b]: Prigionieri (agenti Rivali catturati).
[b]Generale[/b]: Trofei (pezzi Rivali distrutti).
[b]Custode[/b]: Reliquie.
[b]Empate[/b]: Psicoenergia.
Per Magnate, Custode ed Empate contano le risorse sulla plancia più le carte Gilda dello stesso tipo.

[b]Quando dichiarare.[/b] Dichiara un'ambizione in cui sei già in testa o che puoi conquistare entro la fine del capitolo; evita di dichiarare ciò che un Rivale domina. Una buona dichiarazione all'inizio del capitolo vale il segnalino più ricco."""},

{"sez": 0, "titolo": "Il turno: Preludio e azioni", "testo": """Il tuo turno, sia che guidi sia che segui, ha due fasi.

[b]1. Il Preludio.[/b] Prima di spendere i punti azione della carta puoi, in qualsiasi ordine:
- [b]spendere risorse[/b] per azioni extra (vedi il capitolo sulle risorse);
- usare gli effetti [i]Preludio[/i] delle carte Gilda e delle Lore;
- dichiarare l'ambizione, se guidi.

[b]2. Le azioni.[/b] Spendi i punti azione uno alla volta. Ogni punto è un'azione completa scelta tra quelle permesse: puoi ripetere la stessa azione più volte (per esempio tre volte Muovere).

[b]Fine del turno.[/b] Puoi terminare il turno anche senza aver usato tutti i punti: quelli non usati si perdono. Le risorse invece non si perdono se non le spendi.

[b]Nella versione digitale.[/b] Il pannello in basso a destra mostra le azioni ancora disponibili; [b]Termina il turno[/b] chiude il turno in anticipo."""},

{"sez": 0, "titolo": "Le risorse", "testo": """Le risorse si ottengono soprattutto [b]tassando[/b] le città, ma anche con carte e furti in combattimento. Stanno negli spazi risorsa aperti della plancia: se non c'è posto devi scartarne una (scegli tu quale).

[b]Spendere nel Preludio.[/b] Ogni risorsa spesa dà un'azione extra, indipendente dal seme della tua carta:
[b]Materiale[/b]: un'azione Costruire o Riparare.
[b]Carburante[/b]: un'azione Muovere.
[b]Armi[/b]: puoi Combattere con questa carta (un'azione Combattere).
[b]Reliquie[/b]: un'azione Acquisire.
[b]Psicoenergia[/b]: un'azione del seme della Guida.

[b]Tenere per le ambizioni.[/b] Ogni risorsa tenuta conta per un'ambizione: Materiale e Carburante per Magnate, Reliquie per Custode, Psicoenergia per Empate (le Armi non contano per nessuna ambizione). Spendere o tenere è la decisione più frequente del gioco.

[b]Oltraggio.[/b] Non puoi spendere nel Preludio un tipo di risorsa di cui hai Recato Oltraggio.

[b]Nella versione digitale.[/b] Ti viene proposto di spendere una risorsa solo se in quel momento esiste un'azione che puoi davvero svolgere con essa."""},

{"sez": 0, "titolo": "Il controllo", "testo": """[b]Controlli un sistema[/b] se vi hai [b]più navi integre[/b] di ciascun Rivale. Le navi danneggiate e gli edifici non contano per il controllo. Se nessuno ha navi integre, o c'è parità in testa, il sistema non è controllato.

[b]A cosa serve.[/b]
- [b]Tassare[/b] una città Rivale: devi controllare il suo sistema.
- [b]Costruire[/b] in un sistema controllato da un Rivale: l'edificio o la nave entrano danneggiati.
- [b]Fionda[/b]: un portale controllato da un Rivale ferma il viaggio delle tue navi.
- Molte carte e Lore parlano di sistemi controllati.

[b]Consiglio.[/b] Lascia sempre almeno qualche nave integra nei sistemi con le tue città: se un Rivale ti supera di numero, ti tassa le città e ti cattura gli agenti."""},
# ======================================================================== LE AZIONI E IL COMBATTIMENTO
{"sez": 1, "titolo": "Tassare", "testo": """[i]Amministrazione.[/i] Scegli una città e prendi [b]1 risorsa[/b] del tipo del suo pianeta.

[b]Quali città.[/b] Una tua città, ovunque sia, oppure una città Rivale in un sistema che [b]controlli[/b].

[b]Tassare un Rivale.[/b] Se tassi la città di un Rivale, oltre alla risorsa [b]catturi uno dei suoi agenti[/b] dalla sua riserva: diventa tuo Prigioniero (conta per Tiranno).

[b]Limite.[/b] Ogni città può essere tassata una sola volta per turno.

[b]Plancia piena.[/b] Se non hai uno spazio risorsa libero, scegli quale risorsa scartare (anche quella appena presa).

[b]Consiglio.[/b] Tassare è il motore dell'economia: con una carta Amministrazione bassa tassi tre o quattro volte. Costruire città su pianeti di tipi diversi ti dà flessibilità."""},

{"sez": 1, "titolo": "Costruire", "testo": """[i]Costruzione.[/i] Ogni azione costruisce un pezzo.

[b]Città o spazioporto.[/b] Su un [b]pianeta dove hai almeno un pezzo[/b] (nave o edificio) e uno [b]spazio edificio libero[/b]. La città arriva dalla plancia (aprendo spazi risorsa), lo spazioporto dalla riserva.

[b]Nave.[/b] In un sistema con un tuo [b]spazioporto[/b]: metti 1 nave dalla riserva. Ogni spazioporto costruisce al massimo [b]una nave per turno[/b].

[b]Nei sistemi Rivali.[/b] Se un Rivale controlla il sistema, ciò che costruisci entra [b]danneggiato[/b].

[b]Città o spazioporto?[/b] Le città producono risorse (tassandole) e aprono spazi e bonus sulla plancia; gli spazioporti producono navi e fanno partire la Fionda. All'inizio una seconda città vale molto; in un settore conteso uno spazioporto ti dà rinforzi a ogni turno."""},

{"sez": 1, "titolo": "Riparare", "testo": """[i]Amministrazione e Costruzione.[/i] Ogni azione ripara [b]una tua nave danneggiata[/b] o [b]un tuo edificio danneggiato[/b], in qualsiasi sistema.

[b]Perché riparare.[/b] Le navi danneggiate non contano per il controllo e non tirano dadi in combattimento; un pezzo danneggiato colpito di nuovo viene distrutto. Riparare dopo una battaglia ti rimette in piedi senza costruire nulla.

Anche il Materiale speso nel Preludio permette di Riparare."""},

{"sez": 1, "titolo": "Muovere", "testo": """[i]Aggressione e Mobilitazione.[/i] Ogni azione sposta [b]quante navi vuoi[/b] da un sistema a un sistema [b]adiacente[/b]: un pianeta e il portale del suo settore, due pianeti vicini dello stesso settore, due portali vicini sull'anello, oppure i confini sottili 2C-3A e 5C-6A. Le navi danneggiate possono muoversi insieme alle integre.

[b]La Fionda.[/b] Se il sistema di partenza ha un tuo [b]spazioporto[/b], le navi possono proseguire di portale in portale e fermarsi in qualsiasi sistema raggiunto, purché i portali attraversati non siano controllati da un Rivale.

[b]Consigli.[/b] Muovi per prendere il controllo dei sistemi con città Rivali (così puoi tassarle), per difendere le tue città, per preparare un attacco o per raggiungere un pianeta dove costruire. Il Carburante speso nel Preludio dà azioni Muovere in più.

[b]Nella versione digitale.[/b] Scegli il sistema di partenza, poi la destinazione (i sistemi raggiungibili si illuminano), poi quante navi spostare."""},

{"sez": 1, "titolo": "Influenzare", "testo": """[i]Amministrazione e Mobilitazione.[/i] Metti [b]un tuo agente[/b] dalla riserva su una carta della Corte.

[b]A cosa serve.[/b] Gli agenti preparano l'azione Acquisire: per prendere una carta devi avere su di essa [b]più agenti di ciascun Rivale[/b].

[b]Attenzione.[/b] Gli agenti in Corte non sono al sicuro: un Rivale che acquisisce la carta [b]cattura[/b] i tuoi agenti (diventano suoi Prigionieri). Influenzare una carta molto contesa può regalare punti Tiranno a un altro.

[b]Agenti finiti.[/b] Senza agenti in riserva non puoi influenzare: ricordati che i Rivali che tassano le tue città ti catturano gli agenti."""},

{"sez": 1, "titolo": "Acquisire", "testo": """[i]Aggressione.[/i] Prendi una carta della Corte su cui hai [b]più agenti di ciascun Rivale[/b].

[b]Gli agenti.[/b] I tuoi agenti sulla carta tornano nella tua riserva; gli agenti Rivali sulla carta diventano tuoi [b]Prigionieri[/b].

[b]Gilde.[/b] Le carte Gilda restano davanti a te: danno il loro potere e il loro tipo di risorsa conta per le ambizioni.

[b]Vox.[/b] Le carte Vox hanno un effetto [b]Appena Acquisita[/b], che si risolve subito; poi la carta di solito si scarta.

[b]Rifornire la Corte.[/b] Quando una carta lascia la Corte se ne scopre subito un'altra dal mazzo.

Anche le Reliquie spese nel Preludio permettono di Acquisire."""},

{"sez": 1, "titolo": "Combattere: i dadi", "testo": """[i]Aggressione[/i] (o una risorsa Armi spesa nel Preludio). Scegli un sistema dove hai navi e un Rivale presente lì (con navi o edifici): è il [b]difensore[/b].

[b]I dadi.[/b] Tiri [b]un dado per ogni tua nave integra[/b] nel sistema (le danneggiate non tirano), al massimo 6 per tipo, scegliendo come dividerli tra i tre tipi.

[b]Incursione[/b] (dado sicuro): colpisce sulle facce pari, circa una volta su due, e non ti danneggia mai.

[b]Assalto[/b] (dado forte e rischioso). Facce: 2 colpi e 1 colpo a te stesso; faccia vuota; 2 colpi; 1 colpo e 1 a te stesso; 1 colpo e intercettazione; 1 colpo e 1 a te stesso.

[b]Razzia[/b] (contro gli edifici e per rubare). Facce: 1 colpo a un edificio e 1 colpo a te stesso; intercettazione e 2 chiavi; 1 colpo a un edificio e 1 chiave; 1 colpo a te stesso e 1 chiave; intercettazione; 1 colpo a un edificio e 1 colpo a te stesso.

[b]Quando si può razziare.[/b] I dadi Razzia si possono usare solo se il difensore ha edifici in quel sistema, oppure se non ha edifici in tutta la mappa.

[b]Nella versione digitale.[/b] Scegli quanti dadi Assalto, poi quanti Incursione; i restanti diventano Razzia. Il risultato del tiro appare in alto al centro."""},

{"sez": 1, "titolo": "Combattere: colpi e razzie", "testo": """Dopo il tiro gli effetti si risolvono in quest'ordine.

[b]1. Colpi a te stesso.[/b] Prima l'attaccante assegna alle proprie navi i colpi a se stesso.

[b]2. Intercettazione.[/b] Se è uscita almeno una faccia di intercettazione, [b]ogni nave integra del difensore[/b] nel sistema infligge 1 colpo all'attaccante.

[b]3. Colpi al difensore.[/b] I colpi normali vanno prima alle navi del difensore, poi, se non ne restano, ai suoi edifici.

[b]4. Colpi agli edifici.[/b] I colpi della Razzia vanno direttamente agli edifici del difensore nel sistema.

[b]5. Le chiavi.[/b] Se ti resta almeno una nave nel sistema, spendi le chiavi per rubare dalla plancia del difensore: una risorsa (costa da 1 a 3 chiavi secondo lo spazio in cui si trova) o una carta Gilda (costa il suo prezzo in chiavi).

[b]Come si assegnano i colpi.[/b] Un colpo [b]danneggia[/b] un pezzo integro; un colpo a un pezzo già danneggiato lo [b]distrugge[/b]. Di solito chi subisce sceglie quali pezzi colpire, danneggiando prima le navi integre.

[b]Consiglio.[/b] Molti dadi Incursione per indebolire senza rischi; Assalto quando hai molte navi da sacrificare; Razzia per distruggere città e rubare risorse e Gilde."""},

{"sez": 1, "titolo": "Trofei, città distrutte e Oltraggio", "testo": """[b]Trofei.[/b] Ogni pezzo Rivale che distruggi (nave, città o spazioporto) diventa un tuo [b]Trofeo[/b]: conta per l'ambizione Generale. I pezzi che si distruggono da soli tornano nella riserva del proprietario.

[b]Distruggere una città.[/b] Quando una città viene distrutta:
1. il proprietario [b]Reca Oltraggio[/b] del tipo di quel pianeta: scarta tutte le risorse e le carte Gilda di quel tipo (salvo le carte Leali) e mette un agente sullo spazio Oltraggio di quel tipo, che resta bloccato;
2. la città diventa un [b]Trofeo[/b] di chi l'ha distrutta: tornerà al proprietario, sulla sua plancia, quando i Trofei verranno restituiti;
3. chi l'ha distrutta può [b]Soggiogare la Corte[/b]: prende una carta della Corte su cui il difensore ha almeno un agente, come se l'avesse acquisita, e gli agenti di quel Rivale diventano suoi Trofei.

[b]Perché è terribile.[/b] Perdere una città significa perdere risorse, carte, uno spazio sulla plancia e a volte un bonus: proteggi le città con le navi."""},

{"sez": 1, "titolo": "Prigionieri", "testo": """Un agente Rivale catturato diventa tuo [b]Prigioniero[/b]. Si cattura:
- tassando una città Rivale (1 agente dalla sua riserva);
- acquisendo una carta della Corte su cui ci sono agenti Rivali (tutti quegli agenti);
- con alcuni effetti di carte.

I Prigionieri contano per l'ambizione [b]Tiranno[/b]. Inoltre il Rivale ha un agente in meno per influenzare la Corte.

[b]Liberazione.[/b] Quando Tiranno viene calcolata, chi ha ottenuto Potere da Tiranno restituisce i Prigionieri ai proprietari. I Prigionieri di chi non ha preso Potere restano dove sono."""},

{"sez": 1, "titolo": "Fine del round e iniziativa", "testo": """Quando tutti hanno giocato, si stabilisce chi avrà l'iniziativa nel round successivo:
1. se qualcuno ha [b]sottratto[/b] l'iniziativa, passa a lui;
2. altrimenti la prende chi ha [b]Superato con il valore più alto[/b];
3. altrimenti resta a chi ce l'ha.

Le carte giocate vanno negli scarti. Le Leghe rimettono in mano la carta accanto alla quale sono state messe.

[b]L'iniziativa vale.[/b] Chi ha l'iniziativa sceglie il seme e può dichiarare. Avere l'iniziativa all'ultimo round del capitolo è spesso decisivo."""},

{"sez": 1, "titolo": "Fine del capitolo: il Potere", "testo": """Il capitolo finisce quando i giocatori hanno esaurito le carte. Per ogni ambizione con almeno un segnalino si confrontano i punteggi:

[b]Primo posto[/b]: chi ha il punteggio più alto da solo prende il [b]valore alto[/b] di tutti i segnalini su quell'ambizione, più il bonus delle città (+2 o +5).
[b]Secondo posto[/b]: il secondo, da solo, prende il [b]valore basso[/b].
[b]Parità per il primo posto[/b]: i giocatori a pari merito prendono solo il valore basso e nessuno prende il secondo posto.
[b]Parità per il secondo posto[/b]: nessuno lo prende.
Per piazzarsi serve almeno 1 punto.

[b]Esempio.[/b] Su Magnate c'è il segnalino 5/3. Tu hai 3 tra Materiale e Carburante, un Rivale 2, l'altro 0: prendi 5 Potere, il Rivale 3.

[b]Dopo il calcolo.[/b] Chi ha preso Potere da Generale restituisce i Trofei; chi l'ha preso da Tiranno restituisce i Prigionieri. I segnalini tornano disponibili e uno di loro si gira sul lato più ricco. Poi si controlla la fine della partita; se continua, si distribuiscono nuove carte e comincia il capitolo seguente."""},

{"sez": 1, "titolo": "Fine della partita", "testo": """La partita finisce alla fine di un capitolo se qualcuno ha almeno:
[b]33 Potere[/b] con 2 giocatori,
[b]30 Potere[/b] con 3 giocatori,
[b]27 Potere[/b] con 4 giocatori.
Altrimenti finisce alla fine del [b]5° capitolo[/b].

Vince chi ha più Potere; in caso di parità chi viene prima nell'ordine di turno partendo da chi ha l'iniziativa.

Il Potere non si perde mai nel gioco base: un buon capitolo resta tuo. Dal terzo capitolo i segnalini girati valgono di più, quindi le rimonte sono sempre possibili."""},

{"sez": 1, "titolo": "Regole per 2 giocatori", "testo": """[b]Corte.[/b] Solo 3 carte scoperte.

[b]Carte azione.[/b] Senza gli 1 e i 7.

[b]Mulligan.[/b] Chi non ha l'iniziativa, dopo aver visto la mano del primo capitolo, può scartarla e pescarne una nuova.

[b]Il terzo incomodo.[/b] Le risorse dei pianeti dei settori fuori dal gioco formano un giocatore fittizio per le ambizioni: ogni pianeta fuori dal gioco vale 1 punto nell'ambizione del suo tipo (Materiale e Carburante per Magnate, Armi per Generale, Reliquie per Custode, Psicoenergia per Empate). Il giocatore fittizio può prendere il primo o il secondo posto e quindi togliere Potere ai giocatori veri.

[b]Soglia.[/b] Si vince con 33 Potere."""},

{"sez": 1, "titolo": "Consigli di strategia", "testo": """[b]Il primo capitolo.[/b] Costruisci presto una seconda città: apre uno spazio risorsa e raddoppia le tasse. Tieni le navi vicine alle tue città.

[b]Leggi le mani.[/b] Le carte giocate scoperte dicono cosa resta ai Rivali. Se un seme è uscito quasi tutto, guidarlo costringe gli altri a Cambiare o Copiare.

[b]Dichiara con la testa.[/b] Dichiara solo dove puoi vincere. Spesso conviene dichiarare con una carta che altrimenti ti darebbe poche azioni.

[b]Non regalare punti.[/b] Agenti in Corte possono diventare Prigionieri altrui; navi lasciate sole diventano Trofei.

[b]Spendere o tenere.[/b] Una risorsa spesa è un'azione oggi; tenuta è un punto d'ambizione a fine capitolo. Spendi le Armi (non contano per le ambizioni) e tieni ciò che ti fa vincere un'ambizione dichiarata.

[b]La Corte.[/b] Le Gilde Leali, le Leghe e le Gilde che contano per un'ambizione dichiarata sono tra le carte più forti. Acquisire una carta su cui un Rivale ha molti agenti ti dà anche molti Prigionieri.

[b]L'ultimo round.[/b] Conta le carte rimaste: chi guida l'ultimo round decide spesso l'esito delle ambizioni."""},

{"sez": 1, "titolo": "L'interfaccia digitale", "testo": """[b]La mappa 3D.[/b] Al centro. I sistemi che puoi scegliere si illuminano d'oro. Con il mouse: trascina per girare il tavolo, rotella per avvicinarti, tasto destro per spostarti. Su iPad: trascina con un dito per spostare la mappa, pizzica con due dita per avvicinarti, ruota due dita per girare il tavolo, trascinale insieme in su o in giù per inclinarlo. Un tocco breve sceglie un sistema. VISTA riporta la mappa alla posizione iniziale o la mostra dall'alto; i pulsanti meno e più cambiano lo zoom.

[b]A sinistra.[/b] Le plance dei giocatori: Potere, risorse, città ancora sulla plancia, riserve, Trofei, Prigionieri, Oltraggio e carte Gilda.

[b]Accanto alla mappa.[/b] La plancia delle ambizioni con i segnalini dichiarati.

[b]A destra.[/b] La Corte (tocca una carta per ingrandirla) e il diario della partita, dove ogni azione viene scritta. Nella partita guidata qui compare il pannello della guida.

[b]In basso.[/b] La tua mano: le carte sono i comandi, tocca la carta da giocare. A destra la domanda del momento e le scelte possibili.

[b]In alto.[/b] Capitolo, round, chi ha l'iniziativa e la carta Guida del round, con il valore da superare. MENU apre velocità dell'IA, salvataggio, regolamento e ritorno al menu principale."""},
# ======================================================================== ESPANSIONI E CORTE
{"sez": 2, "titolo": "Leader e Lore: il draft", "testo": """Con l'opzione [b]Leader e Lore[/b] ogni giocatore riceve un [b]Leader[/b] (una carta che cambia le regole per lui) e una carta [b]Lore[/b] (una tecnologia o un sapere antico).

[b]Il draft.[/b] Si scoprono un Leader e una Lore in più del numero di giocatori. In [b]ordine inverso di turno[/b] (comincia l'ultimo) ognuno sceglie un Leader e una Lore.

[b]La preparazione.[/b] Il Leader stabilisce le risorse iniziali (al posto di quelle dei pianeti A e B) e a volte cambia i pezzi di partenza nelle posizioni A, B e C.

[b]La Lore.[/b] Resta davanti al giocatore e dà un potere permanente o un'azione alternativa (il nome tra parentesi indica l'azione che la sostituisce o la attiva). Conta come carta della Corte per gli effetti che parlano di carte.

[b]Nella versione digitale.[/b] Le carte appaiono in grande: tocca SCEGLI sotto la carta che vuoi. I capitoli seguenti riassumono tutti i Leader e tutte le Lore."""},
{"sez": 2, "titolo": "I Leader", "auto": "leader"},
{"sez": 2, "titolo": "Le Lore", "auto": "lore"},
{"sez": 2, "titolo": "Le carte della Corte", "auto": "corte"},
# ======================================================================== LA CAMPAGNA
{"sez": 3, "titolo": "La campagna in breve", "testo": """[b]L'Orlo Infestato[/b] (The Blighted Reach) trasforma Arcs in una campagna in [b]tre Atti[/b]. L'Orlo è governato da un [b]Impero[/b] in declino, infestato dalla [b]Piaga[/b] e scosso da [b]Eventi[/b] e [b]Crisi[/b]. Ogni giocatore segue un [b]Destino[/b] segreto con un obiettivo personale.

[b]Struttura.[/b] Gli Atti I e II durano 3 capitoli, l'Atto III 4 capitoli. Non c'è fine anticipata per soglia di Potere: si gioca sempre tutto l'Atto.

[b]Come si vince.[/b] Vince chi ha più Potere alla fine dell'Atto III, sommando i tre Atti (con le perdite dell'Intervallo). In caso di parità vince il Destino A, poi B, poi C, poi l'ordine di turno. Nell'Atto III un Destino C vince subito, alla fine di un capitolo, se ha completato l'obiettivo e ha almeno 1 Potere.

[b]Le regole che restano.[/b] Round, carte azione, ambizioni, azioni e combattimento funzionano come nel gioco base, con le aggiunte descritte nei capitoli seguenti.

[b]Nella versione digitale.[/b] Scegli [b]Campagna[/b] nella schermata di nuova partita. La campagna si salva tra un Atto e l'altro; a destra trovi le informazioni dell'Atto e il [b]Libretto delle regole[/b] con le regole aggiunte dai Destini."""},

{"sez": 3, "titolo": "Preparazione dell'Atto I", "testo": """[b]1. Mappa intera.[/b] Nessuna carta preparazione: tutti e sei i settori sono in gioco.

[b]2. Corte.[/b] Le carte Gilda e Vox della campagna, più una Lore a caso per giocatore mescolata nel mazzo dopo aver scoperto la Corte. Il [b]Consiglio Imperiale[/b] è sempre la prima carta a sinistra, sul lato In Sessione.

[b]3. Carte azione.[/b] Dal 2 al 6 (più 1 e 7 con 4 giocatori) e 2 carte [b]Evento[/b] (3 con 4 giocatori).

[b]4. Editti.[/b] Nel libretto delle regole vanno i tre Editti «Governare l'Orlo Imperiale» mescolati: quello in cima è la [b]Politica[/b] attiva (Pace, Escalation o Guerra). Con 2 giocatori si aggiunge «Le Delegazioni delle Gilde Partono».

[b]5. L'Impero.[/b] Si tirano i dadi: il settore uscito e il successivo sono imperiali, con 1 nave imperiale in ogni loro sistema. Si mettono città Libere sui pianeti del simbolo uscito fuori dall'Impero e 1 Piaga danneggiata in ogni sistema fuori dall'Impero.

[b]6. Destini.[/b] Ognuno pesca 2 Destini A e ne tiene 1, prepara ciò che indica la carta e mette il segnalino obiettivo. Tutti partono Reggenti; il Primo Reggente è chi ha l'iniziativa, se nessun Destino lo indica.

[b]7. Piazzamento.[/b] In ordine di turno, poi in ordine inverso: 3 navi e un edificio su un pianeta con nave imperiale, più 1 risorsa di quel tipo. Gli spazi edificio vuoti dei pianeti imperiali si riempiono di città Libere. Poi 6 carte a testa."""},

{"sez": 3, "titolo": "L'Impero: Reggenti e Fuorilegge", "testo": """Ogni giocatore è [b]Reggente[/b] (fedele all'Impero) o [b]Fuorilegge[/b].

[b]Il controllo dell'Impero.[/b] L'Impero controlla ogni sistema con almeno 1 nave imperiale integra, senza contare le navi dei giocatori. Il [b]Primo Reggente[/b] conta come controllore dei sistemi dell'Impero per ambizioni, obiettivi ed eventi.

[b]Legge della Presenza.[/b] Nel suo turno un Reggente controlla i sistemi dell'Impero dove ha propri pezzi e può usarvi le navi imperiali come fossero sue: muoverle, ripararle, combattere con esse, tassare le città che così controlla.

[b]Legge del Movimento.[/b] Un Reggente muove al massimo 1 nave imperiale per ogni propria nave che si muove con lei verso lo stesso sistema.

[b]Legge della Tregua.[/b] I Reggenti non danneggiano le navi imperiali e non attaccano né tassano Reggenti Rivali nei sistemi con navi imperiali integre. Se un Reggente attacca può aggiungere le navi imperiali; se difende deve aggiungerle.

[b]I Fuorilegge.[/b] Sono liberi dalle leggi: possono attaccare l'Impero (le navi imperiali difendono e il Primo Reggente prende i Trofei), ma l'Impero e i Reggenti fermano la loro Fionda nei portali che controllano.

[b]Cambiare parte.[/b] Si diventa Fuorilegge lasciando l'Impero in un Vertice o non potendo pagare il Tributo; si torna Reggenti con un invito del Primo Reggente o rifondando l'Impero."""},

{"sez": 3, "titolo": "Primo Reggente, Tesoro ed Editti", "testo": """[b]Il Primo Reggente[/b] tiene la tessera del [b]Tesoro Imperiale[/b] e applica gli Editti dell'Impero. Si diventa Primo Reggente acquisendo il Consiglio Imperiale da Reggente.

[b]Il Tesoro.[/b] Le risorse nel Tesoro sono [b]congelate[/b]: contano per le ambizioni del Primo Reggente ma non si spendono. Il Tesoro si svuota all'Intervallo.

[b]Governare l'Orlo Imperiale.[/b] Quando si risolvono gli Editti, il Primo Reggente applica la Politica attiva oppure la cambia mettendo in cima un'altra carta.
1. [b]Tributo[/b]: ogni Reggente (anche il Primo, se può) mette nel Tesoro una risorsa del tipo richiesto. Pace: Reliquie o Psicoenergia. Escalation: Materiale, Carburante o Armi. Guerra: un Trofeo o un Prigioniero. Chi non può dà un agente come Favore; chi non ha agenti può diventare Fuorilegge.
2. [b]Azione Imperiale[/b]. Pace: ogni Reggente ottiene il Potere bonus delle sue città scoperte. Escalation: 2 navi imperiali integre in un sistema dell'Impero. Guerra: 1 Armi a ogni Reggente.

[b]Altri Editti.[/b] I Destini aggiungono al libretto nuovi Editti e Leggi, che si risolvono in ordine di numero."""},

{"sez": 3, "titolo": "Carte Evento", "testo": """Nel mazzo delle azioni ci sono le carte [b]Evento[/b].

[b]Come si giocano.[/b] Solo per [b]seguire[/b]: non si guida con un Evento, non si Copia e non si scarta per sottrarre. Un Evento dà le stesse azioni della carta Guida, a meno che un Rivale abbia già giocato un Evento o acquisito il Consiglio in quel round.

[b]Chi ha solo Eventi.[/b] Se chi ha l'iniziativa ha in mano solo Eventi deve passare l'iniziativa.

[b]Fine del round.[/b] Se nel round è stato giocato un Evento, dopo aver stabilito l'iniziativa chi ce l'ha può convocare un [b]Vertice[/b]; poi si tirano il dado evento e il dado numerico. Il simbolo Crisi scatena le [b]Crisi[/b], il simbolo Editto fa risolvere gli [b]Editti[/b]. Se nello stesso round è stato acquisito il Consiglio, si risolve il Consiglio al posto dell'Evento.

[b]I dadi.[/b] Il dado numerico indica un settore («ammasso tirato»), il dado evento un simbolo di risorsa («pianeti del simbolo»); insieme indicano un pianeta preciso."""},

{"sez": 3, "titolo": "Il Consiglio Imperiale", "testo": """Il [b]Consiglio Imperiale[/b] è la prima carta della Corte.

[b]In Sessione.[/b] Si può influenzare e acquisire come le altre carte.

[b]Acquisito.[/b] Si gira sul lato Deciso e a fine round torna in Corte. Chi l'ha preso:
1. può convocare un [b]Vertice[/b];
2. se è Reggente diventa [b]Primo Reggente[/b] e prende il Tesoro;
3. se è Fuorilegge [b]ruba dal Tesoro[/b] fino a riempire i propri spazi risorsa vuoti, e il Primo Reggente perde 1 Potere per ogni risorsa rubata;
4. sceglie se risolvere le [b]Crisi[/b] o gli [b]Editti[/b].

[b]Deciso.[/b] Non si può influenzare né acquisire. Torna In Sessione all'inizio dell'Atto o con «Appellarsi al Consiglio» durante un Vertice."""},

{"sez": 3, "titolo": "Vertici, Trattative e Favori", "testo": """Un [b]Vertice[/b] si convoca a fine round (con un Evento o con il Consiglio).

[b]Richiamo all'Ordine[/b] (solo chi convoca):
[b]Restituire Favori[/b]: costringe chi ti deve Favori a compiere Trattative, 1 Favore ciascuna.
[b]Appellarsi al Consiglio[/b]: il Consiglio torna In Sessione.
[b]Lasciare l'Impero[/b]: diventi Fuorilegge. Se eri Primo Reggente la tessera passa al Reggente con più Potere; se non ce ne sono il Tesoro torna nella riserva e perdi 1 Potere per risorsa.
[b]Rifondare l'Impero[/b]: se non ci sono Reggenti, torni Reggente e prendi la tessera.

[b]Trattative[/b] (servono entrambi d'accordo): Cedere il Controllo, Delegare l'Autorità, Promettere un Favore, Trasferire Beni, Invitare nell'Impero (il Primo Reggente rende Reggente un Fuorilegge).

[b]Favori.[/b] Sono agenti Rivali sulla tua carta Destino: ricordano chi ti deve qualcosa.

[b]Nella versione digitale.[/b] Le Trattative si propongono e si accettano con finestre di scelta; l'IA accetta solo scambi che giudica vantaggiosi."""},

{"sez": 3, "titolo": "Le Crisi", "testo": """Quando escono le Crisi si risolvono in quest'ordine.

[b]1. Crisi della Piaga.[/b] Ogni Piaga integra infligge 3 colpi, ogni Piaga danneggiata 1 colpo: prima alle navi imperiali del sistema, poi a ogni giocatore con navi nel sistema (ogni colpo a ciascuno), colpendo prima le navi integre.

[b]2. Crisi dei Destini.[/b] I testi Crisi delle carte dei giocatori, in ordine di turno.

[b]3. Crisi della Corte.[/b] I testi Crisi delle carte Vox della Corte, da sinistra a destra (prima le carte attaccate).

Molte Crisi usano i dadi: «ammasso tirato» indica il settore del dado numerico, «pianeti del simbolo» i pianeti del tipo del dado evento, «pianeta tirato» il pianeta indicato dai due dadi insieme."""},

{"sez": 3, "titolo": "La Piaga", "testo": """La [b]Piaga[/b] è una forza ostile che infesta l'Orlo.

[b]Resistente.[/b] Servono [b]2 colpi[/b] per danneggiare una Piaga integra e altri 2 per distruggerla. Distrutta, diventa un Trofeo di chi l'ha distrutta.

[b]In battaglia.[/b] Chiunque può attaccarla: la Piaga difende, viene colpita solo dai colpi e non intercetta.

[b]Movimento.[/b] Una Piaga ferma la Fionda nel suo portale.

[b]Crisi.[/b] Nelle Crisi della Piaga ogni Piaga colpisce le navi nel suo sistema.

[b]All'Intervallo.[/b] Le Piaghe danneggiate si riparano e gli edifici nei sistemi con Piaga e senza navi vengono distrutti. Nei nuovi Atti compare nuova Piaga.

[b]Riserva.[/b] Se la Piaga in riserva finisce, si prende da chi ha più Trofei di Piaga."""},

{"sez": 3, "titolo": "Gli Stati Liberi", "testo": """Le [b]città e gli spazioporti Liberi[/b] appartengono agli Stati Liberi.

[b]Usarli.[/b] Puoi usare gli edifici Liberi nei sistemi che controlli: tassare le città Libere (senza catturare agenti), costruire navi e usare la Fionda dagli spazioporti Liberi, ripararli.

[b]Attaccarli.[/b] Puoi scegliere gli «Stati Liberi» come difensore: difendono i loro edifici. Danneggiarli e distruggerli dà Trofei; distruggere una città Libera ti fa [b]Recare Oltraggio[/b].

[b]Razziarli.[/b] Spendendo una chiave rubi esattamente 1 risorsa del tipo del pianeta."""},

{"sez": 3, "titolo": "I Destini e gli obiettivi", "testo": """Ogni giocatore segue un [b]Destino[/b]: una carta con un obiettivo per l'Atto e una preparazione speciale.

[b]Il segnalino obiettivo.[/b] Parte dalla casella indicata dalla carta e scende verso 0 man mano che compi ciò che il Destino chiede. A [b]0[/b] l'obiettivo è completato. Se non lo completi, all'Intervallo perdi Potere pari al numero della casella in cui si trova.

[b]Destini A[/b] (Atto I): Siniscalco, Fondatore, Magnate, Patrocinatore, Curatore, Partigiano, Ammiraglio, Credente.
[b]Destini B[/b] (Atto II): Esploratore, Egemone, Distruttore, Pirata, Voce, Pacifista, Paciere, Castellano.
[b]Destini C[/b] (Atto III): Signore, Sopravvissuto, Redentore, Guardiano, Naturalista, Spettro, Cospiratore, Giudice.

[b]Scegliere.[/b] All'inizio si pescano 2 Destini A e se ne tiene 1 in segreto. All'Intervallo chi ha completato l'obiettivo pesca 1 Destino del gruppo successivo e può scegliere se tenere il proprio o prendere il nuovo; chi ha fallito ne pesca 2 e rimette il suo.

[b]Set del Destino.[/b] Ogni Destino porta carte proprie: Leggi ed Editti nel libretto, Gilde e Vox nella Corte, segnalini sulla mappa. Le loro immagini si vedono toccando la carta Destino o il Libretto delle regole."""},

{"sez": 3, "titolo": "Regole nuove della campagna", "testo": """[b]Il Libretto delle regole.[/b] Le carte Legge ed Editto aggiunte dai Destini formano il libretto: sono regole valide per tutti. Gli Editti si risolvono in ordine di numero quando esce il simbolo Editto.

[b]Gilde protette.[/b] Le Gilde con una X al posto del costo non possono essere rubate né scartate, se non Recando Oltraggio del loro tipo.

[b]Carte attaccate.[/b] Alcune carte si attaccano sopra una carta della Corte che non ne ha già una; chi acquisisce la carta prende anche quella attaccata.

[b]Risorse congelate.[/b] Non si spendono né si scartano, ma si possono rubare e contano per le ambizioni.

[b]Gettoni dei Destini.[/b] Non si danneggiano e non sono Leali, salvo indicazione.

[b]Ambizioni nuove.[/b] Alcuni Destini aggiungono ambizioni o segnalini speciali, spiegati sulle loro carte."""},

{"sez": 3, "titolo": "L'Intervallo", "testo": """Alla fine degli Atti I e II c'è l'[b]Intervallo[/b].

[b]A) Risoluzione.[/b] Si leggono le carte Risoluzione dei Destini; chi ha fallito l'obiettivo perde Potere pari alla casella del segnalino.

[b]B) Corte.[/b] Tutte le carte tornano nel mazzo tranne il Consiglio; gli agenti tornano ai giocatori; gli scarti della Corte si eliminano.

[b]C) Pulizia.[/b] Trofei e Prigionieri restituiti; risorse congelate e Tesoro nella riserva. Con 2 giocatori anche le risorse sui riquadri ambizione.

[b]D) La Piaga avanza.[/b] Si ripara la Piaga danneggiata; si distruggono navi, edifici e migliorie danneggiati; si distruggono gli edifici nei sistemi con Piaga e senza navi.

[b]E) Iniziativa e Potere.[/b] L'iniziativa va a chi ha più Potere. Chi ha più di 1 Potere ne perde [b]metà[/b] (arrotondando a suo favore).

[b]F) Nuovi Destini.[/b] Si sceglie il Destino del gruppo successivo come descritto nel capitolo sui Destini."""},

{"sez": 3, "titolo": "Atti II e III", "testo": """[b]Preparazione.[/b] Come l'Atto precedente, mantenendo Potere e pezzi sulla mappa, con queste differenze:
- un segnalino ambizione già girato nell'Atto II, due nell'Atto III;
- Corte rimescolata e scoperta, Consiglio In Sessione;
- una Piaga danneggiata su ogni portale senza Piaga e senza navi;
- tiro evento: in ogni settore una Piaga sul pianeta del simbolo (o su tutti i suoi pianeti senza Piaga se c'era già);
- con 2 giocatori, le risorse di due settori tirati sui riquadri ambizione;
- la preparazione del nuovo Destino.

[b]L'Atto III.[/b] Dura 4 capitoli. I Destini A e B hanno [b]due grandi ambizioni[/b] ciascuno: alla fine di ogni capitolo, se le soddisfano, ottengono Potere crescente (2, 3, 4 e 5 Potere per la prima, 4, 8, 14 e 20 per la seconda, a seconda del capitolo). I Destini C hanno invece l'obiettivo da completare: chi lo completa con almeno 1 Potere vince subito.

[b]La fine.[/b] Dopo il 4° capitolo dell'Atto III vince chi ha più Potere."""},

{"sez": 3, "titolo": "La campagna nella versione digitale", "testo": """La versione digitale segue le regole della campagna con alcune semplificazioni, per far scorrere il gioco anche contro l'IA.

[b]Segnalini dei Destini.[/b] Molti gettoni (Stendardi, Seggi, Passaggi, Indizi, Pellegrini e simili) si piazzano o si prendono automaticamente alla fine del turno del loro giocatore, quando le condizioni sono soddisfatte.

[b]Scelte automatiche.[/b] Alcuni effetti facoltativi delle carte Vox e delle Gilde dei set si risolvono con la scelta più vantaggiosa; il bersaglio di alcune azioni alternative lo sceglie il motore.

[b]Trattative.[/b] L'IA accetta solo scambi che giudica vantaggiosi; le proposte si fanno con finestre di scelta.

[b]Ammiraglie.[/b] L'Ammiraglia è una nave che segue la flotta; non tutte le migliorie sono ancora attive.

[b]Dove guardare.[/b] Il diario scrive ogni effetto applicato; il Libretto delle regole (a destra) mostra le carte in gioco; la carta Destino si ingrandisce toccandola."""},
]

## Testo di un capitolo (i capitoli "auto" si costruiscono dai dati del gioco).
static func testo(k: int) -> String:
	var c: Dictionary = CAPITOLI[k]
	match c.get("auto", ""):
		"leader":
			var out := []
			for id in Dati.LEADER_ORDINE:
				var l: Dictionary = Dati.LEADER[id]
				var ris := []
				for r in l["risorse"]:
					ris.append(Dati.NOME_RISORSA[r])
				out.append("[b]%s[/b] (risorse iniziali: %s). %s" % [l["nome"], ", ".join(ris), l["testo"]])
			return "\n\n".join(out)
		"lore":
			var out := []
			for k2 in range(1, 15):
				var id := "l%02d" % k2
				if Dati.LORE.has(id):
					out.append("[b]%s.[/b] %s" % [Dati.LORE[id][0], Dati.LORE[id][1]])
			return "\n\n".join(out)
		"corte":
			var out := ["La Corte ha 25 [b]Gilde[/b] (restano davanti a te; il costo è il numero di chiavi per rubarle in una razzia) e 6 carte [b]Vox[/b] (effetto Appena Acquisita). Le Gilde [b]Leali[/b] ti fanno spendere qualsiasi risorsa come quella del loro tipo; le [b]Leghe[/b] riportano in mano una carta giocata."]
			for k2 in range(1, 32):
				var id := "c%02d" % k2
				var d: Array = Dati.CORTE[id]
				var tipo: String = "Vox" if d[1] == "vox" else "Gilda, %s, costo %d" % [Dati.NOME_RISORSA[d[2]], d[3]]
				out.append("[b]%s[/b] (%s). %s" % [d[0], tipo, Dati.TESTO_CORTE.get(id, "")])
			return "\n\n".join(out)
	return str(c["testo"])
