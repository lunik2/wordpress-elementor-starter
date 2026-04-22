# WordPress Starter Architecture

Diese Datei beschreibt die Zielarchitektur fuer euren standardisierten WordPress-/Elementor-Workflow.

Ziel:

- Projekte immer gleich starten
- Klickdummys nicht als Wegwerf-Artefakte bauen
- von Beginn an eine produktionsfaehige Basis schaffen
- spaetere Umsetzung, Review, Staging und Launch ohne Architekturbruch ermoeglichen

---

## 1. Grundprinzip

Ein Projekt ist von Beginn an eine echte Website-Codebasis.

Der Klickdummy ist nur die erste Projektphase, nicht ein separates System.

Das bedeutet:

- derselbe Code fuer Klickdummy und spaetere Umsetzung
- dieselbe WordPress-Installation fuer Phase 1 und spaetere Ausbaustufen
- dieselbe Theme-/Plugin-Architektur fuer Staging und Produktion

---

## 2. Standard-Stack

### WordPress-Basis

- CMS: WordPress
- Parent Theme: `Hello Theme`
- Child Theme: [`elementor/hello-theme-child`](https://github.com/elementor/hello-theme-child)
- Builder: Elementor
- Optionaler Premium-Builder: Elementor Pro

### Lokale Entwicklungsumgebung

- Standard: `DDEV`
- Container-Runtime: Docker
- Versionsverwaltung: Git
- Remote-Repository: GitHub

### Hosting-Ziel

- Staging: mittwald
- Produktion: mittwald

---

## 3. Repository-Modell

Es gibt zwei Ebenen:

### A. Starter-Repository

Das Starter-Repository ist das interne Template fuer neue Projekte.

Enthaelt:

- `DDEV`-Grundsetup
- WordPress-Grundstruktur
- dokumentierten Plugin-Stack
- Child-Theme-Basis
- Setup-/Seed-Logik
- Projektchecklisten
- Deployment-Dokumentation

### B. Projekt-Repository

Jedes Kundenprojekt bekommt ein eigenes Repository.

Es entsteht aus dem Starter.

Enthaelt:

- projektspezifisches Briefing
- projektspezifische Sitemap
- projektspezifische Assets
- projektspezifische Theme-Anpassungen
- projektspezifische Elementor-Templates
- projektspezifische Seed-Daten / Setup-Dateien

---

## 4. Empfohlene Ordnerstruktur

```text
project-root/
├── .ddev/
├── briefing/
│   ├── project-brief.md
│   ├── sitemap.md
│   └── approvals.md
├── docs/
│   ├── architecture.md
│   ├── deployment.md
│   ├── plugin-policy.md
│   └── qa-checklist.md
├── assets/
│   ├── branding/
│   ├── images/
│   ├── text/
│   └── references/
├── scripts/
│   ├── bootstrap/
│   ├── deploy/
│   └── maintenance/
├── wp-content/
│   ├── mu-plugins/
│   ├── plugins/
│   ├── themes/
│   │   └── hello-theme-child/
│   └── uploads/
├── .gitignore
├── README.md
└── WORDPRESS_PROJECT_CHECKLIST.md
```

Hinweis:

- `uploads/` gehoeren nicht in Git
- projektbezogene Assets koennen in `assets/` versioniert werden
- `wp-content/plugins/` wird nicht ungefiltert versioniert, wenn Plugins extern bezogen werden
- projekt-eigene Plugins oder Setup-Plugins sollten versioniert werden

---

## 5. Theme-Strategie

### Parent Theme

- Immer: `Hello Theme`

### Child Theme

- Immer: `hello-theme-child` als Ausgangsbasis
- Wird projektspezifisch erweitert

### Verantwortlichkeiten des Child-Themes

Das Child-Theme sollte nur projekt- und markenspezifische Dinge enthalten:

- globale Design Tokens
- Typografie
- Farbvariablen
- Header-/Footer-Erweiterungen, falls nicht vollstaendig in Elementor
- Custom Utility-Klassen
- kleine PHP-Anpassungen
- projektbezogene Helper-Funktionen

### Was nicht ins Child-Theme gehoert

- Plugin-Logik
- deployment-spezifische Logik
- grosse Setup-Automation
- projektexterne Standardlogik

Diese Dinge gehoeren in:

- Setup-Plugin
- MU-Plugin
- Deployment-Skripte

---

## 6. Elementor-Strategie

Elementor ist der zentrale Builder fuer:

- Klickdummy
- Layoutaufbau
- Header
- Footer
- Content-Seiten
- spaeter auch finale Design- und Content-Umsetzung

### Standardregeln

- echte Elementor-Widgets bevorzugen
- HTML-Widgets nur gezielt einsetzen
- globale Farben und Typografie definieren
- wiederkehrende Sections systematisch aufbauen
- Header und Footer ueber Elementor Theme Builder anlegen

### Von Beginn an vorgesehen

- Header Template
- Footer Template
- Standard-Page Layout
- CTA-Komponenten
- Formular-Stil
- mobile Navigation
- responsive Container- und Abstandslogik

### Inhalte im Klickdummy

Der Klickdummy soll:

- inhaltlich moeglichst realistisch sein
- strukturell spaeter weiterverwendbar sein
- nicht als reine Platzhalter-Wueste gebaut werden

---

## 7. Setup- / Seed-Strategie

Jedes Projekt sollte ein kleines Setup-/Seed-System haben.

Zweck:

- wiederkehrende Startarbeiten automatisieren
- Projektaufbau beschleunigen
- aus der Checkliste reproduzierbare Ergebnisse erzeugen

### Seed kann typischerweise anlegen

- Seiten
- Menues
- Startseite
- Elementor-Basisdaten
- optionale rechtliche Seiten
- Basisoptionen
- Plugin-Grundkonfigurationen

### Seed sollte nicht blind hart verdrahten

Da die Sitemap immer individuell ist, darf die Seed-Logik nicht von festen Seitenstrukturen ausgehen.

Stattdessen sollte sie mit einem projektbezogenen Input arbeiten:

- Markdown
- YAML
- JSON
- spaeter Formular-Export

---

## 8. Datenmodell fuer den Projektstart

Der Projektstart sollte mindestens auf diesen Inputs basieren:

- Projektname
- Kunde
- Ziel / Scope
- Designreferenzen
- Sitemap
- Seitentypen
- Plugins
- Elementor Pro ja/nein
- Platzhalter erlaubt ja/nein
- Sprachen
- Staging-/Live-Ziel

Langfristig sollte daraus ein maschinenlesbares Projektprofil entstehen.

Empfohlener spaeterer Ausbau:

- `project.config.yaml`

---

## 9. Standardablauf pro Projekt

### Phase 1: Initialisierung

1. Projekt aus Starter erzeugen
2. GitHub-Repo anlegen
3. lokales `DDEV` initialisieren
4. WordPress lokal bootstrappen
5. Theme/Child-Theme bereitstellen
6. Standard-Plugins installieren
7. Checkliste ausfuellen

### Phase 2: Kickoff und Struktur

1. Sitemap finalisieren
2. Seitentypen definieren
3. Header/Footer-Konzept festlegen
4. Styling-Grundlagen anlegen
5. Setup-/Seed ausfuehren

### Phase 3: Klickdummy

1. erste Seiten mit Elementor aufbauen
2. Navigation klickbar machen
3. Staging bereitstellen
4. Review mit Kunde

### Phase 4: Ausbau

1. Inhalte verfeinern
2. Funktionen implementieren
3. SEO und Formulare ergaenzen
4. Performance und QA

### Phase 5: Launch

1. Staging-Freigabe
2. Produktionsdeployment
3. Nachkontrolle
4. Backup und Dokumentation

---

## 10. Was standardisiert werden soll

Diese Dinge sollen im Starter fest definiert sein:

- lokales Entwicklungsmodell
- Theme-Strategie
- Plugin-Policy
- Dokumentationsstruktur
- Staging-/Deployment-Modell
- Projektchecklisten

Diese Dinge sollen pro Projekt individuell bleiben:

- Sitemap
- Seitenstruktur
- Inhalte
- Designrichtung innerhalb des CI-Rahmens
- projektspezifische Funktionen

---

## 11. Architekturentscheidung

Empfohlene Standardentscheidung:

- `DDEV` lokal
- `Hello Theme` + `hello-theme-child`
- Elementor / Elementor Pro als Kern
- GitHub als Template- und Projektbasis
- mittwald Staging frueh einbinden
- mittwald Produktion spaeter ueber sauberen Deployment-Prozess beliefern

Diese Architektur ist darauf optimiert, dass aus einem Klickdummy in den meisten Faellen eine echte Website wird.

