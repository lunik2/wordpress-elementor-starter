# WordPress / Elementor Projekt-Checkliste

Diese Vorlage dient als Master-Checkliste fuer:

- Klickdummys
- Wireframes
- Designabstimmungen mit Kunden
- vollständige WordPress-Entwicklung
- spaetere Staging-, Uebergabe- und Launch-Prozesse

Empfohlene Nutzung:

1. Diese Datei pro Projekt kopieren.
2. Alle Punkte so frueh wie moeglich ausfuellen.
3. Fehlende Punkte markieren statt offen zu lassen.
4. `Must have`, `Should have` und `Nice to have` trennen.

---

## 1. Projektstammdaten

- Projektname:
- Kunde / Marke:
- Ansprechpartner:
- E-Mail:
- Telefon:
- Projektstatus:
  - [ ] Anfrage
  - [ ] Briefing
  - [ ] Klickdummy
  - [ ] Design
  - [ ] Entwicklung
  - [ ] QA
  - [ ] Launch
- Ziel des Projekts:
- Hauptzielgruppe:
- Sekundaere Zielgruppe:
- Projektbeschreibung in 2 bis 5 Saetzen:
- Interne Projektnotizen:

---

## 2. Projektmodus und Scope

- Projektmodus:
  - [ ] reiner Klickdummy
  - [ ] Wireframe
  - [ ] Designprototyp
  - [ ] MVP
  - [ ] vollständige Website
- Soll das Projekt spaeter produktiv weiterentwickelt werden?
  - [ ] ja
  - [ ] nein
- Soll der Dummy nur zur Abstimmung dienen?
  - [ ] ja
  - [ ] nein
- Was ist explizit Teil des Scopes?
- Was ist explizit nicht Teil des Scopes?
- Priorisierung:
  - Must have:
  - Should have:
  - Nice to have:

---

## 3. Technisches Basis-Setup

- Projektordner:
- Git-Repository:
- GitHub-Repo vorhanden?
  - [ ] ja
  - [ ] nein
- Branching-Vorgabe:
- Lokale Umgebung:
  - [ ] Docker
  - [ ] LocalWP
  - [ ] MAMP
  - [ ] Sonstiges:
- Zielumgebung:
  - [ ] lokal
  - [ ] Staging
  - [ ] Produktion
- Zielhosting:
- Domain:
- Staging-Domain:
- Produktions-Domain:
- WordPress-Version:
- PHP-Version:
- Datenbank:
- Permalink-Struktur:
- Mehrsprachigkeit vorgesehen?
  - [ ] ja
  - [ ] nein
- Falls ja, welche Sprachen?
- Benutzerrollen benoetigt?
  - [ ] ja
  - [ ] nein
- Falls ja, welche?

---

## 4. Theme-Strategie

- Basis-Theme:
  - [ ] Hello Elementor
  - [ ] anderes:
- Child-Theme erforderlich?
  - [ ] ja
  - [ ] nein
- Name des Child-Themes:
- Eigene globale Styles im Child-Theme?
  - [ ] ja
  - [ ] nein
- Design Tokens im Child-Theme definieren?
  - [ ] Farben
  - [ ] Typografie
  - [ ] Abstaende
  - [ ] Buttons
  - [ ] Formulare
  - [ ] Karten / Panels
- Custom Code im Theme noetig?
  - [ ] Header-Anpassungen
  - [ ] Footer-Anpassungen
  - [ ] Navigation
  - [ ] CPT / Taxonomien
  - [ ] Utility-Funktionen
  - [ ] Sonstiges:

---

## 5. Elementor-Setup

- Elementor Free:
  - [ ] installieren
  - [ ] nicht noetig
- Elementor Pro:
  - [ ] installieren
  - [ ] nicht noetig
- Lizenz vorhanden?
  - [ ] ja
  - [ ] nein
- Global Colors definieren?
  - [ ] ja
  - [ ] nein
- Global Fonts definieren?
  - [ ] ja
  - [ ] nein
- Global Buttons definieren?
  - [ ] ja
  - [ ] nein
- Theme Builder verwenden?
  - [ ] Header
  - [ ] Footer
  - [ ] Single
  - [ ] Archive
  - [ ] 404
  - [ ] Search Results
- Popup Builder verwenden?
  - [ ] ja
  - [ ] nein
- Form Widget verwenden?
  - [ ] ja
  - [ ] nein
- Welche Widgets muessen editierbar sein?
  - [ ] Heading
  - [ ] Text Editor
  - [ ] Image
  - [ ] Button
  - [ ] Icon
  - [ ] Icon Box
  - [ ] Tabs
  - [ ] Accordion
  - [ ] Divider
  - [ ] Form
  - [ ] Loop Grid
  - [ ] Posts
  - [ ] Video
  - [ ] SVG
  - [ ] HTML nur wenn noetig
- Welche Bereiche duerfen als HTML/CSS gebaut werden?

---

## 6. Plugins

### Pflicht-Plugins

- [ ] Elementor
- [ ] Elementor Pro
- [ ] SEO Plugin:
- [ ] Cookie / Consent:
- [ ] Security:
- [ ] Backup:
- [ ] Performance / Cache:
- [ ] Formular:
- [ ] SMTP / Mail:
- [ ] Mehrsprachigkeit:
- [ ] Custom Fields:
- [ ] Redirects:
- [ ] Analytics / Tracking:
- [ ] Sonstige:

### Plugin-Liste mit Zweck

| Plugin | Pflicht? | Zweck | Lizenz vorhanden? | Installieren? | Konfiguration noetig? |
|---|---|---|---|---|---|
| Elementor | ja | Page Builder | ja | ja | ja |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |

### Plugin-Regeln

- Duerfen nur etablierte Plugins verwendet werden?
  - [ ] ja
  - [ ] nein
- Sollen moeglichst wenige Plugins verwendet werden?
  - [ ] ja
  - [ ] nein
- Gibt es vom Kunden vorgegebene Plugins?
- Gibt es verbotene Plugins?

---

## 7. Marke / CI / Designgrundlagen

- Logo vorhanden?
  - [ ] ja
  - [ ] nein
- Dateiformate:
  - [ ] SVG
  - [ ] PNG
  - [ ] JPG
  - [ ] PDF
- Farbpalette:
  - Primärfarbe:
  - Sekundärfarbe:
  - Akzentfarbe:
  - Hintergrund:
  - Text dunkel:
  - Text hell:
- Typografie:
  - Headline Font:
  - Body Font:
  - Alternative Font:
- Bildsprache:
- Icon-Stil:
- Formensprache:
- Animationsstil:
- Gibt es einen CI-Guide?
  - [ ] ja
  - [ ] nein
- Falls ja, Link / Datei:
- Designreferenzen:
- Negativbeispiele:

---

## 8. Inhalte und Assets

- Texte vorhanden?
  - [ ] vollstaendig
  - [ ] teilweise
  - [ ] noch nicht
- Bilder vorhanden?
  - [ ] vollstaendig
  - [ ] teilweise
  - [ ] noch nicht
- Videos vorhanden?
  - [ ] ja
  - [ ] nein
- Logos von Partnern / Kunden vorhanden?
  - [ ] ja
  - [ ] nein
- Downloads / PDFs vorhanden?
  - [ ] ja
  - [ ] nein
- Ansprechpartner / Teamdaten vorhanden?
  - [ ] ja
  - [ ] nein
- Kontaktinformationen vorhanden?
  - [ ] ja
  - [ ] nein
- Social Links vorhanden?
  - [ ] ja
  - [ ] nein
- Platzhalter erlaubt?
  - [ ] ja
  - [ ] nein
- Stockmaterial erlaubt?
  - [ ] ja
  - [ ] nein
- Texte durch KI vorbereiten?
  - [ ] ja
  - [ ] nein
- Bildmaterial durch KI vorbereiten?
  - [ ] ja
  - [ ] nein

### Asset-Liste

| Asset | Status | Quelle | Format | Verwendung |
|---|---|---|---|---|
| Logo |  |  |  |  |
| Hero Bild |  |  |  |  |
| Teamfotos |  |  |  |  |
| Partnerlogos |  |  |  |  |
|  |  |  |  |  |

---

## 9. Sitemap

- Hauptnavigation:
- Footer-Navigation:
- Utility-Navigation:
- Sprachumschalter noetig?
  - [ ] ja
  - [ ] nein

### Seitenliste

| Seite | Slug | Ebene | Pflicht? | Zweck | Haupt-CTA | Status |
|---|---|---|---|---|---|---|
| Startseite | / | 1 | ja |  |  |  |
| Ueber uns | /ueber-uns/ | 1 |  |  |  |  |
| Leistungen | /leistungen/ | 1 |  |  |  |  |
| Kontakt | /kontakt/ | 1 |  |  |  |  |
| Impressum | /impressum/ | 1 | ja |  |  |  |
| Datenschutz | /datenschutz/ | 1 | ja |  |  |  |
|  |  |  |  |  |  |  |

### Zusätzliche Inhaltstypen

- Blog:
  - [ ] ja
  - [ ] nein
- Projekte / Referenzen:
  - [ ] ja
  - [ ] nein
- Team:
  - [ ] ja
  - [ ] nein
- Jobs:
  - [ ] ja
  - [ ] nein
- FAQs:
  - [ ] ja
  - [ ] nein
- Downloads:
  - [ ] ja
  - [ ] nein
- Events:
  - [ ] ja
  - [ ] nein
- Shop:
  - [ ] ja
  - [ ] nein

---

## 10. Seitenbriefing pro Seite

Diese Sektion fuer jede Seite kopieren.

### Seite: [Name]

- URL / Slug:
- Seitentyp:
  - [ ] Startseite
  - [ ] Standardseite
  - [ ] Landingpage
  - [ ] Kontaktseite
  - [ ] Archiv
  - [ ] Single
  - [ ] Rechtliches
- Ziel der Seite:
- Zielgruppe:
- Hauptbotschaft:
- Primaerer CTA:
- Sekundaerer CTA:
- SEO-Titel:
- Meta Description:
- Inhalte vorhanden?
  - [ ] ja
  - [ ] teilweise
  - [ ] nein
- Platzhalter erlaubt?
  - [ ] ja
  - [ ] nein

#### Gewuenschte Sektionen

- [ ] Hero
- [ ] Intro
- [ ] Leistungen
- [ ] USP / Vorteile
- [ ] Prozess
- [ ] Referenzen
- [ ] Testimonials
- [ ] Team
- [ ] FAQ
- [ ] CTA-Band
- [ ] Kontaktformular
- [ ] Map
- [ ] Downloads
- [ ] Rechtstext
- [ ] Sonstige:

#### Struktur / Notizen

- Sektion 1:
- Sektion 2:
- Sektion 3:
- Sektion 4:
- Sektion 5:

#### Referenzen fuer diese Seite

- Referenz 1:
- Referenz 2:
- Referenz 3:

---

## 11. Header

- Header-Typ:
  - [ ] klassisch
  - [ ] sticky
  - [ ] transparent
  - [ ] schrumpfend beim Scrollen
- Logo links / mittig / rechts:
- Navigationselemente:
- CTA im Header:
- Sprachswitcher im Header:
  - [ ] ja
  - [ ] nein
- Kontaktinfo im Header:
  - [ ] ja
  - [ ] nein
- Mobile Navigation:
  - [ ] Burger
  - [ ] Offcanvas
  - [ ] Dropdown
- Soll Header mit Elementor Theme Builder gebaut werden?
  - [ ] ja
  - [ ] nein
- Besondere Header-Regeln:

---

## 12. Footer

- Footer-Typ:
  - [ ] kompakt
  - [ ] mehrspaltig
  - [ ] mit CTA
  - [ ] mit Kontaktblock
- Footer-Inhalte:
  - [ ] Logo
  - [ ] Kurztext
  - [ ] Navigation
  - [ ] Kontakt
  - [ ] Social Links
  - [ ] Rechtliches
  - [ ] Newsletter
- Soll Footer mit Elementor Theme Builder gebaut werden?
  - [ ] ja
  - [ ] nein
- Besondere Footer-Regeln:

---

## 13. Formulare und Conversion

- Kontaktformular noetig?
  - [ ] ja
  - [ ] nein
- Formulartyp:
  - [ ] Kontakt
  - [ ] Anfrage
  - [ ] Bewerbung
  - [ ] Download
  - [ ] Newsletter
- Formularfelder:
- Pflichtfelder:
- Versand an:
- Speicherung in WordPress:
  - [ ] ja
  - [ ] nein
- Double Opt-in noetig?
  - [ ] ja
  - [ ] nein
- DSGVO Checkbox noetig?
  - [ ] ja
  - [ ] nein
- Danke-Seite oder Success Message?
- CRM / Mailchimp / HubSpot / anderes:

---

## 14. Funktionen

- Blog:
  - [ ] ja
  - [ ] nein
- Suche:
  - [ ] ja
  - [ ] nein
- Filter:
  - [ ] ja
  - [ ] nein
- Custom Post Types:
  - [ ] ja
  - [ ] nein
- Taxonomien:
  - [ ] ja
  - [ ] nein
- Mehrsprachigkeit:
  - [ ] ja
  - [ ] nein
- Mitgliederbereich:
  - [ ] ja
  - [ ] nein
- WooCommerce:
  - [ ] ja
  - [ ] nein
- Terminbuchung:
  - [ ] ja
  - [ ] nein
- Downloads mit Formular:
  - [ ] ja
  - [ ] nein
- Interaktive Karte:
  - [ ] ja
  - [ ] nein
- API-Integrationen:
  - [ ] ja
  - [ ] nein
- Sonstige Funktionen:

---

## 15. SEO und Tracking

- SEO-Plugin:
- Fokus auf SEO bereits im Dummy?
  - [ ] ja
  - [ ] nein
- Meta-Titel pro Seite noetig?
  - [ ] ja
  - [ ] nein
- Meta-Descriptions pro Seite noetig?
  - [ ] ja
  - [ ] nein
- Open Graph vorbereiten?
  - [ ] ja
  - [ ] nein
- Favicon vorhanden?
  - [ ] ja
  - [ ] nein
- Tracking:
  - [ ] Google Analytics
  - [ ] Google Tag Manager
  - [ ] Meta Pixel
  - [ ] LinkedIn Insight
  - [ ] Hotjar
  - [ ] Sonstiges:
- Cookie-Banner noetig?
  - [ ] ja
  - [ ] nein

---

## 16. Performance und Qualitaet

- Mobile first?
  - [ ] ja
  - [ ] nein
- Wichtigste Breakpoints:
- Performance-Ziele:
- Barrierefreiheit relevant?
  - [ ] ja
  - [ ] nein
- Mindestbrowser:
- Bildoptimierung noetig?
  - [ ] ja
  - [ ] nein
- Lazy Loading:
  - [ ] ja
  - [ ] nein
- Fonts lokal hosten?
  - [ ] ja
  - [ ] nein
- QA-Checkliste noetig?
  - [ ] ja
  - [ ] nein

---

## 17. Inhalte fuer Rechtliches

- Impressum vorhanden?
  - [ ] ja
  - [ ] nein
- Datenschutz vorhanden?
  - [ ] ja
  - [ ] nein
- AGB vorhanden?
  - [ ] ja
  - [ ] nein
- Cookie-Text vorhanden?
  - [ ] ja
  - [ ] nein
- Haftungsausschluss noetig?
  - [ ] ja
  - [ ] nein
- Rechtstexte final oder Platzhalter?

---

## 18. Review und Freigabeprozess

- Wer prueft den Klickdummy?
- Wer gibt Design frei?
- Wer gibt Inhalte frei?
- Wer gibt technische Umsetzung frei?
- Wie viele Review-Schleifen sind eingeplant?
- Was ist Freigabekriterium fuer Phase 1?
- Was ist Freigabekriterium fuer Phase 2?
- Was ist Freigabekriterium fuer Launch?

---

## 19. Deployment / Launch / Uebergabe

- Soll spaeter von lokal nach Staging migriert werden?
  - [ ] ja
  - [ ] nein
- Soll spaeter von Staging nach Produktion migriert werden?
  - [ ] ja
  - [ ] nein
- Backup-Strategie:
- Deployment-Methode:
- Zugangsdaten vorhanden?
  - [ ] Hosting
  - [ ] Domain
  - [ ] SMTP
  - [ ] Analytics
  - [ ] CDN
  - [ ] Elementor Pro
- Uebergabe noetig?
  - [ ] Editor-Schulung
  - [ ] Dokumentation
  - [ ] Video Walkthrough
  - [ ] Wartungsplan

---

## 20. Offene Punkte

| Punkt | Status | Verantwortlich | Deadline | Notiz |
|---|---|---|---|---|
|  |  |  |  |  |
|  |  |  |  |  |
|  |  |  |  |  |

---

## 21. Minimal-Infos, die fuer einen Start mindestens benoetigt werden

Wenn es schnell gehen soll, reichen fuer den ersten Aufschlag mindestens:

- Projektname
- Ziel des Projekts
- Klickdummy oder echte Website
- gewuenschte Sitemap
- Designreferenzen
- Logo / Farben / Schriften falls vorhanden
- Liste der Pflicht-Plugins
- Elementor Free oder Pro
- Inhalte echt oder Platzhalter
- gewuenschte erste Seiten fuer den Aufbau

---

## 22. Empfohlener Ablauf

1. Projektstammdaten und Scope ausfuellen.
2. Sitemap und Seitenbriefings festlegen.
3. Designgrundlagen und Assets sammeln.
4. WordPress-Setup, Theme, Child-Theme und Plugins installieren.
5. Elementor-System mit Header, Footer und globalen Styles aufbauen.
6. Klickdummy / Wireframe erstellen.
7. Review mit Kunde.
8. Anpassungen.
9. Inhalte finalisieren.
10. Funktionale Entwicklung und QA.

