# schnitzler-autografen-static -- Repo-Beschreibung

## Zweck

Statische Website fuer das "Verzeichnis der Autografen von Arthur Schnitzler". Die XML-Daten aus dem Daten-Repo [schnitzler-autografen-data](https://github.com/arthur-schnitzler/schnitzler-autografen-data) werden per XSLT-Transformation (Saxon-HE) in HTML-Seiten umgewandelt. Gebaut mit dem [DSE-Static-Cookiecutter](https://github.com/acdh-oeaw/dse-static-cookiecutter) der ACDH-CH (OeAW).

## Verzeichnisstruktur

| Verzeichnis / Datei | Beschreibung |
|---|---|
| `build.xml` | Ant-Build: steuert alle XSLT-Transformationen (Saxon 9 HE) |
| `fetch_data.sh` | Laedt Daten-Repo als ZIP von GitHub, entpackt nach `data/` |
| `xslt/` | XSLT-Stylesheets (Haupt- und Partial-Templates) |
| `xslt/partials/` | Wiederverwendbare XSLT-Bausteine (Navbar, Footer, Head, Entities usw.) |
| `html/` | Ausgabeverzeichnis fuer generierte HTML-Dateien; enthaelt auch statische Assets |
| `html/vendor/` | Third-Party-JS/CSS: Bootstrap 5.3.5, Bootstrap Icons, Tabulator, Typesense, Leaflet u.a. |
| `html/css/`, `html/js/`, `html/images/` | Eigene Stylesheets, Skripte, Bilder |
| `pyscripts/make_ts_index.py` | Python-Skript: baut Typesense-Suchindex aus den TEI-XML-Editionen |
| `shellscripts/dl_imprint.sh` | Laedt Impressum-XML |
| `oai-pmh/` | OAI-PMH-Dateien und Generierungsskript |
| `docker/Dockerfile` | Docker-Setup (nginx) |
| `saxon/` | Saxon-HE JAR + Lizenzen |
| `schnitzler-autografen-data-main/` | Lokale Kopie des Daten-Repos (nicht Teil des Builds, Referenz) |
| `.github/workflows/build.yml` | GitHub-Actions-Workflow: fetch, ant-build, Typesense-Index, GitHub-Pages-Deploy |
| `pyproject.toml` | Python-Abhaengigkeiten: acdh-tei-pyutils, jinja2, typesense |

## Build-Prozess

1. `./fetch_data.sh` -- Daten von GitHub holen, nach `./data/` entpacken
2. `ant` -- fuehrt `build.xml` aus: XSLT-Transformationen der TEI-XML-Dateien zu HTML
3. Optional: `python pyscripts/make_ts_index.py` -- Typesense-Suchindex erstellen

### Generierte Seiten (via build.xml)

- `index.html` -- Startseite (aus `data/meta/about.xml`)
- `toc.html` -- Inhaltsverzeichnis
- `*.html` aus `data/editions/*.xml` -- Einzelne Autografen-Seiten
- `*.html` aus `data/meta/*.xml` -- Meta-Seiten
- `listperson.html`, `listplace.html`, `listorg.html` -- Register
- `beacon.txt` -- GND-BEACON-Datei
- `api.xml` -- API-Endpunkt
- `404.html` -- Fehlerseite

## Tech-Stack

- **XSLT 2.0** (Saxon-HE 9) via Apache Ant
- **Bootstrap 5.3.5** + Bootstrap Icons
- **Typesense** fuer Volltextsuche
- **Python 3.12+** mit acdh-tei-pyutils, jinja2, typesense
- **GitHub Actions** fuer CI/CD (manueller Trigger)
- **GitHub Pages** als Hosting

## Deployment

Manuell via GitHub Actions (`workflow_dispatch`) unter `.github/workflows/build.yml`. Deployed den Inhalt von `./html/` auf GitHub Pages.

---

## Aenderungsprotokoll

_Hier werden Aenderungen dokumentiert, die im Rahmen von Claude-Code-Sessions vorgenommen werden._

(Noch keine Aenderungen vorgenommen.)
