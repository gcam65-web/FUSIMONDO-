# FUSIMONDO

App iOS per visualizzare e selezionare l'ora locale in tutto il mondo.

## Funzionalità

- **Orologio locale** — mostra l'ora del dispositivo con fuso orario UTC
- **Città del mondo** — oltre 30 città con fusi orari IANA aggiornati
- **Selezione città** — aggiungi o rimuovi città dalla tua lista personale
- **Ricerca** — trova città per nome, paese o fuso orario
- **Dettaglio** — tocca una città per vedere ora, data, offset UTC e differenza rispetto a te
- **Aggiornamento live** — gli orologi si aggiornano ogni secondo
- **Persistenza** — le città selezionate vengono salvate tra le sessioni
- **Widget Home Screen** — tre formati (piccolo, medio, grande) con orologi mondiali sincronizzati con l'app

## Widget Home Screen

Dopo aver installato l'app, aggiungi il widget FUSIMONDO dalla schermata Home:

| Formato | Contenuto |
|---------|-----------|
| **Piccolo** | Orologio locale con bandiera e offset UTC |
| **Medio** | Fino a 3 città selezionate nell'app |
| **Grande** | Orologio locale + fino a 5 città con differenza oraria |

Il widget legge le città salvate nell'app tramite App Group (`group.com.fusimondo.app`) e si aggiorna automaticamente quando modifichi la lista.

> **Nota:** in Xcode, abilita la capability **App Groups** su entrambi i target (app e widget) con l'identificatore `group.com.fusimondo.app`.

## Requisiti

- Xcode 15+
- iOS 17.0+
- iPhone e iPad

## Installazione

1. Apri `FUSIMONDO/FUSIMONDO.xcodeproj` in Xcode
2. Seleziona il tuo team di sviluppo in **Signing & Capabilities**
3. Abilita **App Groups** (`group.com.fusimondo.app`) sui target FUSIMONDO e FUSIMONDOWidget
4. Scegli un simulatore o dispositivo iOS
5. Premi **Run** (⌘R)

## Struttura del progetto

```
FUSIMONDO/
├── FUSIMONDO.xcodeproj/
├── FUSIMONDO/
│   ├── FUSIMONDOApp.swift
│   ├── ContentView.swift
│   ├── Shared/                 # Codice condiviso app + widget
│   ├── Models/
│   └── Views/
└── FUSIMONDOWidget/            # Estensione WidgetKit
    ├── FUSIMONDOWidget.swift
    ├── FUSIMONDOWidgetProvider.swift
    └── FUSIMONDOWidgetEntryView.swift
```

## Tecnologie

- SwiftUI + WidgetKit
- Foundation (`TimeZone`, `DateFormatter`)
- App Group (`UserDefaults`) per condivisione dati app/widget
- Combine per il timer dell'orologio

## Licenza

MIT
