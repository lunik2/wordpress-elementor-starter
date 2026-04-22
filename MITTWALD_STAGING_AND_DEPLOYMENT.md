# Mittwald Staging And Deployment

Diese Datei beschreibt den empfohlenen Workflow fuer:

- fruehes Staging
- Kundenreview
- sauberes Deployment
- mittwald als Staging- und Produktionsplattform

---

## 1. Zielbild

Es gibt drei Umgebungen:

### Lokal

- Entwicklung in `DDEV`
- schnelles Bauen
- Elementor-Arbeit
- Setup-/Seed-Ausfuehrung
- lokale Tests

### Staging

- mittwald
- passwortgeschuetzte Kundenreview-Umgebung
- Review, Abstimmung, Freigaben
- Integrations- und Abnahmestand

### Produktion

- mittwald
- Live-Website
- kontrollierte Releases

---

## 2. Grundregel

Staging soll moeglichst frueh eingebunden werden.

Aber:

- Staging ist Review- und Abnahmeumgebung
- lokale Entwicklung bleibt die Hauptarbeitsumgebung

Das vermeidet:

- direkte Bastelarbeit auf dem Server
- unklare Aenderungsstaende
- unkontrollierte Unterschiede zwischen lokal und Server

---

## 3. Empfohlener Workflow

### Phase 1: lokaler Start

1. Projekt lokal mit `DDEV` aufsetzen
2. Theme, Child-Theme und Plugins installieren
3. erste Sitemap umsetzen
4. Klickdummy lokal aufbauen

### Phase 2: fruehes Staging

1. mittwald-Staging-App vorbereiten
2. Deployment-Pfad einrichten
3. ersten Stand nach Staging deployen
4. passwortgeschuetzte Review-URL mit Kunde teilen

### Phase 3: laufende Projektarbeit

1. lokal entwickeln
2. gezielt nach Staging deployen
3. Kunde reviewed auf Staging
4. Freigaben dokumentieren

### Phase 4: Produktion

1. finalen Stand von Staging ableiten
2. Produktionsdeployment ausfuehren
3. Nachkontrolle

---

## 4. Was fuer mittwald benoetigt wird

Fuer eine saubere Anbindung werden mindestens benoetigt:

- mittwald-Projekt
- Staging-App oder Staging-Installation
- Produktions-App oder Produktivprojekt
- SSH-Zugang
- SSH-Key-basierte Authentifizierung
- Domain / Subdomain fuer Staging
- Domain fuer Produktion

Optional, aber sehr hilfreich:

- mittwald API Token
- mittwald CLI (`mw`)
- definierte App-IDs / Installation-IDs

---

## 5. Lokales Arbeiten mit DDEV und mittwald

Empfohlener Standard:

- Entwicklung lokal in `DDEV`
- mittwald frueh fuer Staging nutzen

mittwald dokumentiert eine offizielle `DDEV`-Integration.

Typische Schritte:

1. lokales Projektverzeichnis erstellen
2. `mw ddev init <app-id> --project-name <projektname>`
3. optional `ddev pull mittwald`
4. `ddev start`

### Wichtig

`ddev push mittwald` kann fuer fruehe Entwicklungs- und Klickdummy-Phasen nuetzlich sein.

Aber:

- es ist kein langfristig sauberer Release-Prozess
- es kann Code und Datenbank ueberschreiben
- fuer produktionsnahe Projekte sollte spaeter ein kontrollierter Deployment-Prozess verwendet werden

---

## 6. Deployment-Empfehlung

### Nicht als langfristiger Hauptweg

- manuelles Server-Basteln
- unkontrolliertes Pushen einzelner Dateien
- dauerhaftes Verwenden von `ddev push mittwald` als Release-Prozess

### Empfohlener professioneller Weg

- GitHub als Code-Quelle
- SSH-Zugriff auf mittwald
- kontrolliertes Deployment
- spaeter bevorzugt mit `Deployer`

Warum:

- Releases werden reproduzierbar
- Aenderungen sind nachvollziehbar
- Rollbacks werden einfacher
- Staging und Live lassen sich klar trennen

---

## 7. Deployment-Modell fuer WordPress

Da WordPress nicht nur aus Code besteht, muessen Code und Laufzeitdaten getrennt behandelt werden.

### Code

- Theme
- Child-Theme
- projektinterne Plugins
- MU-Plugins
- Deployment-Skripte
- Konfiguration

### Laufzeitdaten

- Datenbank
- Uploads
- Formulareintraege
- Cache
- Sessions

### Grundregel

Code wird deployt.

Laufzeitdaten werden nicht blind ueberschrieben.

---

## 8. Empfohlene Deployment-Strategie pro Projektphase

### Klickdummy-Phase

Erlaubt:

- schneller Upload / erster Staging-Stand
- notfalls vereinfachter Push auf Staging

Ziel:

- schnelle Reviewfaehigkeit

### Umsetzungsphase

Empfohlen:

- strukturierter Deployment-Weg
- kein blindes Ueberschreiben der kompletten Umgebung
- gezielte Behandlung von Datenbankaenderungen

### Produktionsphase

Pflicht:

- kontrollierter Deployment-Prozess
- Backups
- Rollback-Option
- definierte Verantwortlichkeiten

---

## 9. Staging-Regeln

Staging sollte:

- passwortgeschuetzt sein
- indexierungssicher sein
- eine eigene URL haben
- moeglichst nah an Produktion laufen
- nicht fuer dauerhafte Direktbearbeitung verwendet werden

### Staging ist fuer

- Kundenreview
- interne Freigabe
- Inhaltspflege vor Launch
- technische Abnahme

### Staging ist nicht fuer

- unversionierte Schnellfixes
- dauerhafte Handarbeit direkt auf dem Server

---

## 10. Produktionsregeln

Produktion darf nur beliefert werden, wenn:

- Staging freigegeben wurde
- Backups vorliegen
- Datenbankstrategie geklaert ist
- Cache-/Security-/Cookie-Plugins korrekt konfiguriert sind
- rechtliche Seiten vorhanden sind

---

## 11. Was ich fuer eine mittwald-Anbindung praktisch brauche

Wenn ich eine Staging- oder Deployment-Anbindung fuer euch technisch vorbereiten oder ausfuehren soll, brauche ich:

- mittwald-Zugang oder bereits vorbereitete App
- SSH-Zugang
- SSH-Key oder Freigabe zur Einrichtung
- optional `mw` Token
- Ziel-App fuer Staging
- Ziel-App fuer Produktion
- Freigabe fuer Shell-/Netzwerkzugriffe in der jeweiligen Arbeitsumgebung

---

## 12. Standardentscheidung fuer euren Workflow

Empfohlene Standardentscheidung:

- `DDEV` lokal
- mittwald-Staging frueh einbinden
- Kunde reviewt auf Staging
- produktionsreifer Deployment-Weg von Beginn an mitdenken
- `ddev push mittwald` nur als frueher Hilfsweg, nicht als finales Deploymentsystem
- mittelfristig standardisiert auf Git + SSH + Deployer

