# Mittwald Onboarding Checklist

Diese Checkliste beschreibt, was fuer ein neues Projekt auf mittwald benoetigt wird, damit Staging und spaeter Produktion sauber funktionieren.

---

## 1. Grunddaten

- [ ] Kunde / Projektname festgelegt
- [ ] Staging benoetigt
- [ ] Produktion benoetigt
- [ ] Domainkonzept geklaert
- [ ] Verantwortlichkeiten geklaert

Notizen:

- Projekt:
- Kunde:
- Staging-Domain:
- Produktions-Domain:

---

## 2. Mittwald-Zugaenge

- [ ] mittwald-Konto vorhanden
- [ ] Projekt / Space vorhanden
- [ ] App / Installation vorhanden
- [ ] SSH-Zugang verfuegbar
- [ ] SSH-Key eingerichtet
- [ ] optional `mw` CLI Zugriff vorhanden
- [ ] optional API Token vorhanden

---

## 3. Zielumgebungen

### Staging

- [ ] Staging-App angelegt
- [ ] Staging-URL definiert
- [ ] Passwortschutz geplant oder aktiv
- [ ] Suchmaschinenindexierung verhindern

### Produktion

- [ ] Produktions-App angelegt oder geplant
- [ ] Live-Domain definiert
- [ ] SSL/TLS geklaert

---

## 4. Deployment-Voraussetzungen

- [ ] GitHub-Repo vorhanden
- [ ] lokales Projekt laeuft
- [ ] Deployment-Modell festgelegt
- [ ] SSH-Zugriff getestet
- [ ] Staging-Ziel technisch erreichbar

Empfohlene Entscheidung:

- [ ] lokales Arbeiten mit `DDEV`
- [ ] Staging auf mittwald
- [ ] spaeter Deployment via Git + SSH + Deployer

---

## 5. WordPress-spezifische Punkte

- [ ] Datenbank-Strategie geklaert
- [ ] Upload-Strategie geklaert
- [ ] Plugin-Lizenzen verfuegbar
- [ ] SMTP / Mail-Konzept geklaert
- [ ] Caching-Konzept geklaert
- [ ] Security-Plugin-Konzept geklaert
- [ ] Backup-Konzept geklaert

---

## 6. Staging fuer Kundenreview vorbereiten

- [ ] Staging ist erreichbar
- [ ] Passwortschutz aktiv
- [ ] `blog_public = 0`
- [ ] Cookie-/Tracking-Status bewusst gesetzt
- [ ] Demo-/Review-Inhalte plausibel
- [ ] Kunde hat Review-Link

---

## 7. Produktion vorbereiten

- [ ] Freigabe aus Staging dokumentiert
- [ ] Rechtliches vorhanden
- [ ] Backup vor Launch vorhanden
- [ ] Caching konfiguriert
- [ ] Security konfiguriert
- [ ] SMTP getestet
- [ ] Formulare getestet
- [ ] SEO-Basis gesetzt

---

## 8. Was ich fuer technische Umsetzung benoetige

Wenn ich mittwald technisch direkt anbinden oder Deployments vorbereiten soll, brauche ich mindestens:

- [ ] SSH-Zugang
- [ ] SSH-Key oder Freigabe zur Einrichtung
- [ ] Ziel-App fuer Staging
- [ ] Ziel-App fuer Produktion
- [ ] Freigabe fuer Shell-/Netzwerkzugriffe

Optional, aber hilfreich:

- [ ] `mw` CLI Zugang
- [ ] API Token
- [ ] bestehende App-ID / Installations-ID

---

## 9. Definition of Done

Das Projekt ist sauber fuer mittwald vorbereitet, wenn:

- Staging bereitsteht
- Deployments grundsaetzlich moeglich sind
- Kunde eine Review-URL hat
- Live-Umgebung vorbereitet ist
- technische Zugriffe dokumentiert sind

