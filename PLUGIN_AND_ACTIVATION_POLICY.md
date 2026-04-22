# Plugin And Activation Policy

Diese Datei definiert den Standard fuer euren WordPress-/Elementor-Plugin-Stack.

Ziel:

- reproduzierbarer Projektstart
- klarer Plugin-Standard
- saubere Trennung zwischen installiert und aktiviert
- weniger Seiteneffekte in fruehen Klickdummy-Phasen

---

## 1. Grundregel

Nicht jedes Plugin, das standardmaessig zum Stack gehoert, muss von Beginn an aktiv sein.

Es gibt drei Klassen:

1. Immer installieren und immer aktivieren
2. Immer installieren, aber nur bei Bedarf aktivieren
3. Nur projektspezifisch installieren

---

## 2. Standard-Plugin-Stack

Festgelegt:

- `ACF PRO`
- `All-In-One Security (AIOS)`
- `Disable Gutenberg`
- `Post Duplicator`
- `Elementor`
- `Elementor Pro`
- `SVG Support`
- `The SEO Framework`
- `UpdraftPlus`
- `Borlabs Cookie`
- `WP Fastest Cache`

Wichtig:

- `ACF` Free wird nicht zusaetzlich installiert
- Standard ist nur `ACF PRO`

---

## 3. Immer installieren und aktivieren

Diese Plugins sind Teil der produktiven Arbeitsbasis und sollten sofort aktiv sein:

- `ACF PRO`
- `Disable Gutenberg`
- `Post Duplicator`
- `Elementor`
- `Elementor Pro`
- `SVG Support`
- `The SEO Framework`

### Begruendung

Diese Plugins:

- stoeren den fruehen Layout- und Klickdummy-Prozess nicht
- sind fuer euren eigentlichen Workflow zentral
- werden in fast jedem Projekt direkt benoetigt

---

## 4. Immer installieren, aber standardmaessig nicht sofort aktivieren

Diese Plugins gehoeren zum Standard-Stack, sollten aber nicht blind ab Projektminute 1 aktiv sein:

- `All-In-One Security (AIOS)`
- `UpdraftPlus`
- `Borlabs Cookie`
- `WP Fastest Cache`

### Begruendung

Diese Plugins koennen:

- lokale Entwicklung beeinflussen
- Cache- oder Login-Verhalten veraendern
- Cookie-/Consent-Logik fruehzeitig in den Weg stellen
- Workflows im Editor erschweren

### Aktivierungszeitpunkt

- vor internem Review
- vor Staging-Freigabe
- spaetestens vor Produktivgang
- oder wenn das Projekt sie frueher konkret benoetigt

---

## 5. Aktivierungslogik nach Projektphase

### Phase 1: lokaler Projektstart

Aktiv:

- `ACF PRO`
- `Disable Gutenberg`
- `Post Duplicator`
- `Elementor`
- `Elementor Pro`
- `SVG Support`
- `The SEO Framework`

Nicht aktiv:

- `AIOS`
- `UpdraftPlus`
- `Borlabs Cookie`
- `WP Fastest Cache`

### Phase 2: erster Klickdummy

Aktiv wie in Phase 1.

Zusatz:

- `Borlabs Cookie` nur wenn echte Tracking-/Consent-Flows gezeigt werden muessen

### Phase 3: Staging / Review

Pruefen und je nach Projekt aktivieren:

- `AIOS`
- `Borlabs Cookie`
- `WP Fastest Cache`
- `UpdraftPlus`

### Phase 4: Produktivvorbereitung

Pflichtpruefung:

- `AIOS`
- `Borlabs Cookie`
- `WP Fastest Cache`
- `UpdraftPlus`

---

## 6. Plugin-Installationsreihenfolge

Empfohlene Reihenfolge:

1. `Elementor`
2. `Elementor Pro`
3. `Disable Gutenberg`
4. `Post Duplicator`
5. `SVG Support`
6. `The SEO Framework`
7. `ACF PRO`
8. `AIOS`
9. `UpdraftPlus`
10. `Borlabs Cookie`
11. `WP Fastest Cache`

---

## 7. Plugin-Konfigurationsprinzip

Grundregel:

- Installation standardisieren
- Aktivierung phasenbezogen steuern
- Konfiguration dokumentieren

Konfigurationen sollten:

- nachvollziehbar sein
- pro Projekt dokumentiert werden
- nicht ausschliesslich manuell im Backend erfolgen

Langfristig sinnvoll:

- Setup-/Seed-Plugin fuer Standardoptionen
- projektspezifische Konfigurationsnotizen in `docs/`

---

## 8. ACF-Rolle im Standardprozess

`ACF PRO` ist Teil des Standards.

Es soll verwendet werden fuer:

- strukturierte Inhaltsfelder
- projektbezogene Optionsseiten
- wiederkehrende Komponenten mit klaren Datenstrukturen
- spaetere funktionale Erweiterungen

Es soll nicht verwendet werden fuer:

- reine Layoutarbeit, die Elementor besser leisten kann
- unnoetige Feldkomplexitaet ohne echten Nutzen

---

## 9. Elementor-Rolle im Standardprozess

`Elementor` und `Elementor Pro` sind Kernbestandteil des Systems.

Sie werden verwendet fuer:

- Klickdummy
- Seitenlayout
- Header
- Footer
- responsive Content-Strukturen
- spaeter finale Contentpflege

### Standardentscheidung

Elementor Pro wird als fester Bestandteil des Workflows betrachtet.

---

## 10. Sicherheit, Cache und Consent

Diese drei Themen sollen nicht ignoriert werden, aber auch nicht zu frueh die Entwicklung blockieren.

### Sicherheit

- Plugin: `AIOS`
- Aktivierung vor produktionsnahen Staging-Phasen oder spaeter

### Cache

- Plugin: `WP Fastest Cache`
- Aktivierung ab performancerelevanter Staging-Phase

### Consent

- Plugin: `Borlabs Cookie`
- Aktivierung spaetestens vor oeffentlicher oder trackingrelevanter Nutzung

---

## 11. Backup-Strategie

- Plugin: `UpdraftPlus`
- nicht zwingend fuer den fruehen lokalen Klickdummy
- sinnvoll ab Staging / produktionsnaher Phase

Backups sollten zusaetzlich nicht nur pluginbasiert gedacht werden.

Ergaenzend relevant:

- Hosting-Backups
- Datenbank-Dumps
- Deploy-/Release-Strategie

---

## 12. Standardentscheidung

Empfohlene Standardentscheidung fuer euren Workflow:

### Sofort aktiv

- `ACF PRO`
- `Disable Gutenberg`
- `Post Duplicator`
- `Elementor`
- `Elementor Pro`
- `SVG Support`
- `The SEO Framework`

### Installiert, aber spaeter aktivieren

- `AIOS`
- `UpdraftPlus`
- `Borlabs Cookie`
- `WP Fastest Cache`

Diese Policy passt zu eurem Ziel:

- frueh detaillierte Klickdummys
- spaetere vollstaendige Umsetzung auf derselben Basis
- professioneller Betriebspfad bis mittwald Livegang

