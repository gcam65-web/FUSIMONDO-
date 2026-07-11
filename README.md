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

## Requisiti

- Xcode 15+
- iOS 17.0+
- iPhone e iPad

## Installazione

1. Apri `FUSIMONDO/FUSIMONDO.xcodeproj` in Xcode
2. Seleziona il tuo team di sviluppo in **Signing & Capabilities**
3. Scegli un simulatore o dispositivo iOS
4. Premi **Run** (⌘R)

## Struttura del progetto

```
FUSIMONDO/
├── FUSIMONDO.xcodeproj/
└── FUSIMONDO/
    ├── FUSIMONDOApp.swift      # Entry point
    ├── ContentView.swift       # Vista principale
    ├── Models/
    │   ├── WorldCity.swift     # Modello città e catalogo
    │   └── TimeZoneStore.swift # Store con logica orari
    └── Views/
        ├── WorldClockView.swift   # Schermata principale
        ├── CityRowView.swift      # Riga città nella lista
        ├── CityPickerView.swift   # Selezione città
        └── TimeDetailView.swift   # Dettaglio fuso orario
```

## Tecnologie

- SwiftUI
- Foundation (`TimeZone`, `DateFormatter`)
- `UserDefaults` per la persistenza
- Combine per il timer dell'orologio

## Licenza

MIT
