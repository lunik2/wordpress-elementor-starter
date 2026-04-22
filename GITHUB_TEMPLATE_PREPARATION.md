# GitHub Template Preparation

Diese Datei beschreibt, wie dieses Repository vom Arbeitsstand in ein sauberes GitHub-Template ueberfuehrt werden soll.

---

## 1. Ziel

Das GitHub-Template soll nur die Dinge enthalten, die fuer neue Projekte wirklich als Starter notwendig sind.

Nicht hinein sollen:

- projektspezifische Inhalte
- lokale Test- oder Demo-Artefakte
- heruntergeladene Fremdplugins oder Fremdthemes
- Laufzeitdaten
- lokale Entwicklungsreste

---

## 2. Soll im Template bleiben

- `.ddev/`
- `briefing/`
- `assets/` als Struktur, aber ohne projektfremde Inhalte
- `docs/`
- `scripts/`
- `wp-content/mu-plugins/starter-bootstrap.php`
- Child-Theme-Basis, sofern sie bewusst Teil des Starters ist
- Projekt- und Architektur-Dokumentation
- Bootstrap-Skripte
- `.gitignore`
- `README.md`

---

## 3. Soll vor Template-Erstellung geprueft oder entfernt werden

- lokale Demo-Seeds
- Proof-of-Concept-Code fuer einzelne Kundenprojekte
- heruntergeladene Plugin-Ordner wie `wp-content/plugins/elementor/`
- heruntergeladene Premium-Plugin-Dateien
- lokal heruntergeladene Parent-Themes
- fruehere Test-Themes wie `playground-theme`

---

## 4. Soll nicht versioniert werden

- `project.config.yaml`
- Premium-Plugin-ZIPs in `assets/plugins/`
- Uploads
- Caches
- Backups
- fremdbezogene Standard-Plugins aus dem Plugin-Repository

---

## 5. Empfohlener Template-Finalisierungsschritt

1. Template-Inhalt final festlegen.
2. nicht benoetigte Demo-Dateien gezielt entfernen.
3. `README.md` auf Starter-Fokus pruefen.
4. `.gitignore` gegen reale Projektpraxis pruefen.
5. Bootstrap-Skripte einmal in frischer Umgebung testen.
6. dann erst GitHub-Template-Repository erzeugen.

### Vor erstem GitHub-Push konkret pruefen

- `project.config.example.yaml` ist neutral und ohne echte Zugangsdaten
- `project.config.yaml` ist nicht versioniert
- `assets/plugins/` enthaelt keine Premium-ZIPs
- `wp-content/themes/hello-elementor-child/` ist neutral
- es gibt keine projektspezifischen Seeds oder Kundeninhalte mehr
- `.gitignore` schliesst Runtime-Daten sauber aus
- `README.md` beschreibt den Starter statt eines konkreten Demos

---

## 6. Entscheidungen fuer den aktuellen Stand

- `DDEV` ist die Standard-Entwicklungsumgebung.
- `docker-compose.yml` ist bewusst nicht Teil des finalen Starters.
- Das Child-Theme bleibt als neutrale Starter-Basis im Repository.
- Projektspezifische Seeds gehoeren nicht in das finale Template.
- Das Repository soll inhaltlich moeglichst neutral bleiben.
