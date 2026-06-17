# AppPanico

App iOS SwiftUI per aiutare durante attacchi di panico. Progetto già strutturato per aprire con Xcode.

Funzionalità principali:
- Schermata iniziale calma con grande pulsante di emergenza
- Respirazione guidata 4-4-6 con animazione
- Grounding 5-4-3-2-1
- Frasi calmanti (predefinite + aggiunta personalizzata)
- Pulsante rapido per chiamare un numero (modificabile)
- Diario post-attacco salvato localmente

Come aprire e testare in Xcode:
1. Apri `AppPanico.xcodeproj` con Xcode (versione raccomandata: 14+)
2. Seleziona un simulatore iPhone o un dispositivo fisico
3. Premi Run (⌘R)

Note tecniche:
- Tutti i dati sono salvati localmente nella cartella Documents dell'app attraverso JSON.
- Non sono usati server esterni.

Nota importante:
Questa app può aiutarti a calmarti, ma non sostituisce il supporto di un professionista.

Miglioramenti futuri suggeriti:
- Aggiungere suoni delicati sincronizzati con la respirazione
- Condividere il diario in PDF (opzionale)
- Accessibilità: VoiceOver e contrasto aumentato
- Timer configurabili per la respirazione
