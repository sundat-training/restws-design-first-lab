#!/bin/bash

# Generate PHP (Symfony) Server from OpenAPI Spec

set -e

echo "==========================================="
echo "Design-First Lab: PHP Code-Generator"
echo "==========================================="

# Prüfen ob openapi-generator-cli installiert ist
if ! command -v openapi-generator &> /dev/null; then
    echo "Installiere openapi-generator-cli..."
    npm install -g @openapitools/openapi-generator-cli
fi

echo ""
echo "Generiere PHP Symfony Server..."
echo ""

# Code generieren
openapi-generator generate \
    -i openapi.yaml \
    -g php-symfony \
    -o ./generated/bookstore-api-php \
    --additional-properties=projectName=bookstore-api

echo ""
echo "==========================================="
echo "Generierung abgeschlossen!"
echo "==========================================="
echo ""
echo "Starten des Servers:"
echo "  cd generated/bookstore-api-php"
echo "  composer install"
echo "  php bin/console server:run"
echo ""
echo "Server läuft auf: http://localhost:8080"
echo ""
