# Starter Bootstrap Workflow

Diese Datei beschreibt den praktischen Start eines neuen Projekts auf Basis dieses Repositories.

---

## 1. Neues Projekt erzeugen

1. GitHub-Repository aus dem Starter erzeugen.
2. Repository lokal klonen.
3. `project.config.example.yaml` nach `project.config.yaml` kopieren.
4. `scripts/bootstrap/init-project.sh` ausfuehren.
5. projektspezifisches Briefing in `briefing/` anlegen oder Template-Dateien anpassen.

---

## 2. Lokale Umgebung starten

1. `ddev start`
2. `scripts/bootstrap/install-wordpress.sh` ausfuehren.
3. `scripts/bootstrap/install-standard-plugins.sh` ausfuehren.
4. `scripts/bootstrap/install-child-theme.sh` ausfuehren.
5. `scripts/bootstrap/apply-plugin-policy.sh` ausfuehren.
6. MU-Plugin `starter-bootstrap.php` pruefen.

---

## 3. Projektstart

1. [WORDPRESS_PROJECT_CHECKLIST.md](/Users/lummerra/Documents/Playground/WORDPRESS_PROJECT_CHECKLIST.md:1) kopieren und projektspezifisch ausfuellen.
2. Sitemap im Briefing festhalten.
3. Designreferenzen in `assets/references/` sammeln.
4. Standard-Plugins installieren.
5. Aktivierungslogik gemaess [PLUGIN_AND_ACTIVATION_POLICY.md](/Users/lummerra/Documents/Playground/PLUGIN_AND_ACTIVATION_POLICY.md:1) anwenden.
6. Premium-Plugin-ZIPs bei Bedarf in `assets/plugins/` ablegen.
7. Falls ein bestehendes Projekt importiert wird, `install-wordpress.sh` ueberspringen und statt dessen Import-/Sync-Workflow verwenden.

---

## 4. Erste Bauphase

1. Header/Footer mit Elementor Theme Builder aufsetzen.
2. erste Seiten fuer den Klickdummy anlegen.
3. projektbezogenen Seed oder Setup-Logik in `wp-content/plugins/` bzw. `mu-plugins/` ablegen.
4. fruehes Staging gemaess [MITTWALD_STAGING_AND_DEPLOYMENT.md](/Users/lummerra/Documents/Playground/MITTWALD_STAGING_AND_DEPLOYMENT.md:1) vorbereiten.

---

## 5. Ziel

Jedes neue Projekt soll innerhalb kurzer Zeit:

- lokal startbar
- technisch standardisiert
- fuer Elementor vorbereitet
- und auf mittwald-Staging reviewfaehig sein
