# Design-First Lab: Buchladen API

Design-First bedeutet, die OpenAPI-Spec vor dem Code zu schreiben. In diesem Lab erstellst du eine Bookstore API und generierst Server-Code daraus.

## Ziel

1. OpenAPI Spec für eine Buchladen API erstellen
2. Code für drei Sprachen generieren
3. Spec mit Spectral validieren
4. Contract-First Workflow anwenden

## Voraussetzungen

- Docker & Docker Compose
- npm (für Code-Generatoren)
- Spectral CLI (optional)

---

## Übung 1: OpenAPI Spec analysieren

### Swagger UI starten

```bash
cd /projekt-1-task-api/diverse/design-first-lab
docker compose -f docker-compose.ui.yml up -d
```

**URLs:**
- Swagger UI: http://localhost:8080
- Mock-Server: http://localhost:4010

### Endpunkte

| Ressource | Endpunkte |
|-----------|-----------|
| `/books` | GET (paginated), POST |
| `/books/{id}` | GET, PUT, DELETE |
| `/authors` | GET, POST |
| `/authors/{id}` | GET |

### Spec-Struktur

```yaml
openapi: 3.1.0
info:
  title: Bookstore API
  version: 1.0.0

servers:
  - url: http://localhost:4010
    description: Mock Server

paths:
  /books:
    get:
      # Pagination + Filterung
    post:
      # Neues Buch erstellen

  /books/{id}:
    get:
      # Einzelnes Buch
    put:
      # Buch aktualisieren
    delete:
      # Buch löschen

  /authors:
    get:
      # Alle Autoren
    post:
      # Neuen Autor erstellen

components:
  schemas:
    Book:
      # Book-Schema
    Author:
      # Author-Schema
    Error:
      # Error-Schema
```

---

## Übung 2: Code generieren

### Node.js (Express)

```bash
./generator-scripts/generate-node.sh
```

Oder direkt:

```bash
openapi-generator generate \
  -i openapi.yaml \
  -g nodejs-express \
  -o ./generated/bookstore-api-node
```

**Starten:**

```bash
cd generated/bookstore-api-node
npm install
npm start
# Server läuft auf http://localhost:8080
```

### PHP (Symfony/Laravel)

```bash
./generator-scripts/generate-php.sh
```

```bash
openapi-generator generate \
  -i openapi.yaml \
  -g php-symfony \
  -o ./generated/bookstore-api-php
```

### C# (ASP.NET Core)

```bash
./generator-scripts/generate-csharp.sh
```

```powershell
openapi-generator generate ^
  -i openapi.yaml ^
  -g aspnetcore ^
  -o .\generated\bookstore-api-csharp
```

### Generierte Struktur (Node.js)

```
generated/bookstore-api-node/
├── package.json
├── index.js
├── src/
│   ├── api/
│   │   ├── default-api.js
│   │   └── index.js
│   ├── index.js
│   └── utils.js
├── test/
│   └── api/
│       └── default-api.spec.js
└── README.md
```

---

## Übung 3: Spec validieren

### Spectral installieren und ausführen

```bash
# Global installieren
npm install -g @stoplight/spectral-cli

# Validieren
spectral lint openapi.yaml
```

### Spectral Regeln (.spectral.yaml)

```yaml
rules:
  operation-id-naming-convention:
    message: "Operation ID must be in PascalCase"
    given: $.paths.*.*.operationId
    then:
      function: casing
      functionOptions:
        type: pascal

  path-kebab-case:
    message: "Path must be in kebab-case"
    given: $.paths[*]
    then:
      function: pattern
      functionOptions:
        match: "^/([a-z0-9]+-)*[a-z0-9]+(/[a-z0-9]+-)*[a-z0-9]+)*$"

  required-description:
    message: "Operation must have a description"
    given: $.paths.*.*
    then:
      function: truthy
      field: description

  integer-format:
    message: "Integer should use int32 or int64 format"
    given: $.components.schemas..properties[*]
    then:
      function: schema
      functionOptions:
        validateSchema: true
```

### Häufige Fehler beheben

| Fehler | Ursache | Lösung |
|--------|---------|--------|
| Missing required property | Schema unvollständig | Pflichtfelder ergänzen |
| Invalid pattern | Regex-Fehler | Pattern korrigieren |
| Unknown reference | Falscher $ref | Pfad prüfen |
| Invalid format | Falsches Format | Format-Angabe prüfen |

---

## Übung 4: Spec-Änderungen im Workflow

### Workflow: Spec-First Development

```
1. Spec schreiben/ändern
2. Spec validieren (spectral)
3. Mock-Server testen (prism)
4. Code generieren (openapi-generator)
5. Implementierung ergänzen
6. Tests ausführen
```

### Umgang mit Spec-Änderungen

1. **Kleine Änderungen** (neues Feld hinzufügen)
   - Spec aktualisieren
   - Tests anpassen
   - Implementierung erweitern

2. **Breaking Changes** (Feld entfernen, Pfad ändern)
   - Version erhöhen (v2)
   - Alte API parallel bereitstellen
   - Client-Migration planen

---

## Testen

### Mit Mock-Server

```bash
# Mock-Server starten
docker compose -f docker-compose.prism.yml up -d

# Tests ausführen
# Siehe tests.http
```

### Mit curl

```bash
# Alle Bücher abrufen
curl http://localhost:4010/books

# Einzelnes Buch
curl http://localhost:4010/books/1

# Buch erstellen
curl -X POST http://localhost:4010/books \
  -H "Content-Type: application/json" \
  -d '{"title":"Neues Buch","author_id":1,"price":19.99}'

# Buch aktualisieren
curl -X PUT http://localhost:4010/books/1 \
  -H "Content-Type: application/json" \
  -d '{"price":24.99}'

# Buch löschen
curl -X DELETE http://localhost:4010/books/1
```

---

## Aufgaben

| Aufgabe | Erledigt |
|---------|----------|
| Swagger UI geöffnet | [ ] |
| GET /books getestet | [ ] |
| POST /books getestet | [ ] |
| PUT /books/{id} getestet | [ ] |
| DELETE /books/{id} getestet | [ ] |
| GET /authors getestet | [ ] |
| Spectral Validierung ausgeführt | [ ] |
| Node.js Code generiert | [ ] |
| Generierten Server gestartet | [ ] |

---

## Generierte Server

| Sprache | Verzeichnis | Port |
|---------|-------------|------|
| Node.js | `generated/bookstore-api-node` | 8080 |
| PHP | `generated/bookstore-api-php` | 8080 |
| C# | `generated/bookstore-api-csharp` | 8080 |

---

## Reflexionsfragen

### Verständnisfragen

1. Warum ist es sinnvoll, die Spec vor dem Code zu schreiben?
2. Welche Vorteile bietet die parallele Entwicklung mit Mocks?
3. Wie gehen Sie mit Änderungen an der Spec um?

### Praxisfragen

1. Wie oft sollte die Spec aktualisiert werden?
2. Welche Tests sollten basierend auf der Spec erstellt werden?
3. Wie gehen Sie mit Breaking Changes um?

---

## Siehe auch

- [OpenAPI Spec](openapi.yaml)
- [Tests](tests.http)
- [Spectral Regeln](.spectral.yaml)
- [Generator-Scripts](generator-scripts/)
- [[API Mocking]]
- [[{xpln rest design-first explanation]]
