# WordPress Elementor Starter

Dieses Repository ist als interner Starter fuer wiederkehrende WordPress-/Elementor-Projekte gedacht.

Ziel:

- Projekte standardisiert starten
- Klickdummys auf produktionsfaehiger Basis bauen
- spaetere Umsetzung ohne Architekturbruch fortsetzen
- lokale Entwicklung mit `DDEV`
- spaetere Staging-/Produktionsanbindung an mittwald

## Enthalten

- WordPress-/Elementor-Architekturdokumente
- Projekt-Checkliste
- DDEV-Basis
- Bootstrap-Skripte fuer Projektstart, WordPress-Setup und Plugin-Policy
- MU-Plugin fuer projektweite Bootstrap-Defaults
- Struktur fuer `briefing/`, `assets/`, `docs/` und `scripts/`
- neutrales `hello-elementor-child` als Starter-Basis

## Empfohlener Start

1. Repository als neues Projekt verwenden.
2. `project.config.example.yaml` nach `project.config.yaml` kopieren.
3. `scripts/bootstrap/init-project.sh` ausfuehren.
4. `ddev start`
5. `scripts/bootstrap/install-wordpress.sh`
6. `scripts/bootstrap/install-standard-plugins.sh`
7. `scripts/bootstrap/install-child-theme.sh`
8. `scripts/bootstrap/apply-plugin-policy.sh`

## Wichtige Dokumente

- [WORDPRESS_PROJECT_CHECKLIST.md](/Users/lummerra/Documents/Playground/WORDPRESS_PROJECT_CHECKLIST.md:1)
- [WORDPRESS_STARTER_ARCHITECTURE.md](/Users/lummerra/Documents/Playground/WORDPRESS_STARTER_ARCHITECTURE.md:1)
- [MITTWALD_STAGING_AND_DEPLOYMENT.md](/Users/lummerra/Documents/Playground/MITTWALD_STAGING_AND_DEPLOYMENT.md:1)
- [PLUGIN_AND_ACTIVATION_POLICY.md](/Users/lummerra/Documents/Playground/PLUGIN_AND_ACTIVATION_POLICY.md:1)
- [STARTER_BOOTSTRAP_WORKFLOW.md](/Users/lummerra/Documents/Playground/STARTER_BOOTSTRAP_WORKFLOW.md:1)
- [DDEV_SETUP_MACOS.md](/Users/lummerra/Documents/Playground/DDEV_SETUP_MACOS.md:1)

## Hinweis zum aktuellen Stand

Dieses Arbeitsverzeichnis enthaelt noch lokale Prototype-Artefakte aus dem bisherigen Aufbau.

Vor dem finalen GitHub-Template sollten diese gezielt geprueft werden:

- lokale Demo-/Proof-of-Concept-Dateien
- temporare WordPress-Installationen
- heruntergeladene Standard-Plugins oder Themes
- projektspezifische Seeds oder Layout-Demos

Die empfohlene Bereinigung ist in [GITHUB_TEMPLATE_PREPARATION.md](/Users/lummerra/Documents/Playground/GITHUB_TEMPLATE_PREPARATION.md:1) dokumentiert.

## Template-Kern

Die eigentliche Template-Basis besteht aus:

- `.ddev/`
- `briefing/`
- `assets/`
- `docs/`
- `scripts/`
- `wp-content/mu-plugins/starter-bootstrap.php`
- `wp-content/themes/hello-elementor-child/`
- den Architektur- und Workflow-Dokumenten

Nicht Teil des finalen Templates sein sollen:

- projektspezifische Seeds
- Demo-Themes
- lokal heruntergeladene Plugin-Ordner
- Premium-Plugin-ZIPs
- Laufzeitdaten und Uploads

## Veroeffentlichung als GitHub-Template

Empfohlener Ablauf:

1. finalen Template-Inhalt pruefen
2. Bootstrap-Skripte in frischer Umgebung testen
3. initialen Starter-Commit erstellen
4. Repository nach GitHub pushen
5. Repository in GitHub als `Template repository` markieren
