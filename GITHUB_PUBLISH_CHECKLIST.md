# GitHub Publish Checklist

Diese Checkliste beschreibt den Weg vom lokalen Starter-Repository zum sauberen GitHub-Template.

---

## 1. Inhalt vor dem Push pruefen

- [ ] `README.md` beschreibt den Starter statt eines konkreten Demos
- [ ] `project.config.example.yaml` ist neutral
- [ ] `project.config.yaml` ist nicht vorhanden oder nicht versioniert
- [ ] `assets/plugins/` enthaelt keine Premium-ZIPs
- [ ] keine Kundeninhalte im Repository
- [ ] keine Test- oder Demo-Seeds im Repository
- [ ] keine lokal installierten Fremdplugins im Repository
- [ ] keine Laufzeitdaten oder Uploads im Repository
- [ ] `.gitignore` ist auf Starter-Nutzung abgestimmt

---

## 2. Technischen Stand pruefen

- [ ] Bootstrap-Skripte vorhanden
- [ ] Skripte sind ausfuehrbar
- [ ] `DDEV`-Konfiguration ist vorhanden
- [ ] Child-Theme ist neutral
- [ ] MU-Plugin ist vorhanden
- [ ] Dokumentation ist konsistent

---

## 3. Lokalen Git-Stand pruefen

- [ ] `git status` ist sauber oder bewusst vorbereitet
- [ ] unerwuenschte Dateien sind nicht gestaged
- [ ] Foundation-Commit ist sinnvoll benannt
- [ ] Branchname ist passend

---

## 4. Repository auf GitHub anlegen

- [ ] neues privates Repository anlegen
- [ ] sinnvoller Name, z. B. `wordpress-elementor-starter`
- [ ] Beschreibung setzen
- [ ] Sichtbarkeit auf `private`
- [ ] kein unnoetiges Auto-Scaffolding auf GitHub erzeugen, wenn lokal schon ein Repo existiert

---

## 5. Erster Push

- [ ] Remote setzen
- [ ] aktuellen Branch pushen
- [ ] `main` als Default Branch pruefen
- [ ] Repository-Inhalt auf GitHub kurz kontrollieren

---

## 6. Template markieren

- [ ] Repository in GitHub als `Template repository` markieren
- [ ] Beschreibung ergaenzen
- [ ] interne Nutzungsnotiz hinterlegen

---

## 7. Nach dem Push

- [ ] kurz aus Template ein Testprojekt erzeugen
- [ ] Bootstrap-Prozess in frischer Kopie pruefen
- [ ] Fehler oder fehlende Dateien nachziehen

---

## 8. Empfohlene GitHub-Einstellungen

- [ ] Repository privat
- [ ] nur internes Team hat Zugriff
- [ ] optional Branch-Schutz fuer `main`
- [ ] optional Issues aktivieren
- [ ] Template-Status aktivieren

---

## 9. Definition of Done

Der Starter ist fertig fuer GitHub, wenn:

- er neutral ist
- er dokumentiert ist
- er lokal bootstrapbar ist
- er keine projektspezifischen Reste mehr enthaelt
- er als Template fuer neue Projekte verwendbar ist

