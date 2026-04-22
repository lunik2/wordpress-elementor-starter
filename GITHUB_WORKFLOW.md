# GitHub Workflow

Dieses Dokument beschreibt den empfohlenen GitHub-Workflow fuer ein kleines Agentur-Setup mit zwei Personen, die Entwicklung und Design gemeinsam abdecken.

Ziel:

- wenig Overhead
- klare Trennung zwischen Starter und Kundenprojekten
- saubere Nachvollziehbarkeit
- einfache Zusammenarbeit

---

## 1. Grundmodell

Es gibt zwei Repository-Typen:

### A. Starter-Repository

Beispiel:

- `wordpress-elementor-starter`

Eigenschaften:

- privat
- internes Template
- nur fuer euch beide
- Basis fuer neue Projekte

### B. Projekt-Repository

Beispiel:

- `kunde-projektname`

Eigenschaften:

- privat
- aus dem Starter erzeugt
- enthaelt den echten Projektcode
- ist mit Staging und spaeter Produktion verbunden

---

## 2. Wer hat Zugriff

Da ihr zu zweit arbeitet, ist das Modell bewusst einfach:

- beide haben Vollzugriff auf Starter-Repo
- beide haben Vollzugriff auf Projekt-Repos
- Kunden erhalten standardmaessig keinen GitHub-Zugang

Kundenfeedback erfolgt ueber:

- mittwald-Staging
- E-Mail
- Kommentarlisten
- Projektmanagement-Tool

---

## 3. Warum Kunden nicht direkt in GitHub arbeiten sollten

Fuer euren Workflow ist GitHub primaer ein internes Produktionswerkzeug.

GitHub eignet sich fuer euch gut fuer:

- Code
- Dokumentation
- Starter-Weiterentwicklung
- Historie
- technische Abstimmung

Fuer Kunden ist meist besser:

- klickbare Staging-URL
- visuelle Review
- klarer Freigabeprozess

Nur wenn ein Kunde sehr technisch arbeitet und das ausdruecklich moechte, sollte er Zugriff auf ein konkretes Projekt-Repo bekommen.

Nie empfohlen:

- Kunden Zugriff auf das Starter-Repo geben

---

## 4. Branching

Das Branching soll bewusst einfach bleiben.

### Starter-Repo

Empfohlen:

- `main`

Bei groesseren Aenderungen:

- kurzer Feature-Branch
- danach Merge in `main`

### Projekt-Repos

Empfohlen:

- `main`

Optional:

- `staging`

Feature-Branches nur dann, wenn:

- ihr parallel an groesseren Themen arbeitet
- ein Umbau riskanter ist
- mehrere zusammenhaengende Aenderungen gebuendelt werden sollen

---

## 5. Praktischer Arbeitsmodus

### Starter-Weiterentwicklung

1. Aenderung im Starter lokal umsetzen
2. pruefen
3. committen
4. in das Starter-Repo pushen

### Neues Kundenprojekt

1. neues Repo aus dem Starter erzeugen
2. lokal klonen
3. `project.config.yaml` anlegen
4. Bootstrap-Prozess ausfuehren
5. Projektbriefing und Sitemap fuellen
6. Klickdummy aufbauen

### Kundenreview

1. lokalen Stand nach Staging bringen
2. Staging-URL mit Kunde teilen
3. Feedback dokumentieren
4. Aenderungen umsetzen

---

## 6. Commits

Commits sollen kurz und eindeutig sein.

Empfohlene Beispiele:

- `Set up project bootstrap workflow`
- `Add staging deployment notes`
- `Build first homepage clickdummy`
- `Refine Elementor header and footer`
- `Prepare project for client review`

Keine guten Commits:

- `stuff`
- `changes`
- `fix`

---

## 7. Pull Requests

Da ihr nur zu zweit seid, muessen Pull Requests nicht fuer jede Kleinigkeit Pflicht sein.

Sinnvoll sind PRs vor allem:

- bei groesseren Starter-Aenderungen
- bei riskanteren Refactors
- wenn ein Review wirklich Mehrwert bringt

Fuer kleine, klare Aenderungen kann direkter Push okay sein, wenn ihr diszipliniert arbeitet.

---

## 8. Empfohlene GitHub-Einstellungen

### Starter-Repo

- privat
- als Template markieren
- optional Schutz fuer `main`

### Projekt-Repos

- privat
- optional Branch-Schutz fuer `main`
- optional Branch `staging`, wenn Deployments daran gekoppelt werden

---

## 9. Labels / Issues

Wenn ihr Issues nutzt, reicht ein sehr kleines Set:

- `briefing`
- `design`
- `build`
- `content`
- `review`
- `launch`

Mehr Komplexitaet ist fuer zwei Personen meistens nicht noetig.

---

## 10. Empfohlener Standard fuer euch

Die sinnvollste GitHub-Struktur fuer euren Fall:

- 1 privates internes Starter-Repo
- 1 privates Repo pro Kundenprojekt
- beide mit Vollzugriff
- Kundenfeedback ueber Staging
- GitHub primär intern

Das ist schnell, sauber und skaliert fuer eure Teamgroesse am besten.

