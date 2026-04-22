# DDEV Setup macOS

Diese Datei beschreibt die empfohlene Installation von `DDEV` auf macOS fuer den WordPress-/Elementor-Starter.

---

## 1. Voraussetzungen

Vor `DDEV` muss eine funktionierende Container-Runtime vorhanden sein.

Empfohlen:

- Docker Desktop

Alternativ nur wenn bewusst gewuenscht:

- Colima
- OrbStack

Fuer den Starter ist Docker Desktop der einfachste gemeinsame Nenner.

---

## 2. Docker pruefen

Vor der `DDEV`-Installation pruefen:

```sh
docker --version
docker compose version
```

Wenn Docker nicht laeuft, zuerst Docker Desktop starten.

---

## 3. DDEV auf macOS installieren

Empfohlener Weg ueber Homebrew:

```sh
brew install ddev/ddev/ddev
```

Danach pruefen:

```sh
ddev version
```

---

## 4. Falls `ddev` nach Installation nicht gefunden wird

Dann meist:

- Terminal neu starten
- Shell neu laden
- Homebrew-Pfad pruefen

Beispiel:

```sh
echo $PATH
which ddev
```

Bei Apple Silicon liegt Homebrew oft unter:

```sh
/opt/homebrew/bin
```

Falls noetig:

```sh
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

---

## 5. DDEV fuer den Starter pruefen

Im Projektordner:

```sh
ddev start
```

Wenn das erfolgreich ist, kann der Starter-Workflow weitergehen.

Danach:

```sh
scripts/bootstrap/install-wordpress.sh
scripts/bootstrap/install-standard-plugins.sh
scripts/bootstrap/install-child-theme.sh
scripts/bootstrap/apply-plugin-policy.sh
```

---

## 6. Typische Probleme

### Docker laeuft nicht

- Docker Desktop starten
- danach `ddev start` erneut ausfuehren

### Port-Konflikte

- bestehende lokale Webserver pruefen
- DDEV-Projekt neu starten

### `ddev` nicht im PATH

- Shell neu laden
- Homebrew-Pfad pruefen

### Rechte / macOS Sicherheitsdialoge

- Docker Desktop und Terminal die noetigen Rechte geben

---

## 7. Definition of Done

`DDEV` ist korrekt eingerichtet, wenn:

- `ddev version` funktioniert
- `ddev start` im Starter-Repo funktioniert
- WordPress-Installation per Bootstrap-Skript startet

