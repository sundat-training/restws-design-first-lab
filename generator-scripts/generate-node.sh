#!/bin/bash

# Generate Node.js (Express) Server from OpenAPI Spec

set -e

echo "==========================================="
echo "Design-First Lab: Node.js Code-Generator"
echo "==========================================="

# Prüfen ob openapi-generator-cli installiert ist
if ! command -v openapi-generator &> /dev/null; then
    echo "Installiere openapi-generator-cli..."
    npm install -g @openapitools/openapi-generator-cli
fi

echo ""
echo "Generiere Node.js Server..."
echo ""

# Code generieren
openapi-generator generate \
    -i openapi.yaml \
    -g nodejs-express \
    -o ./generated/bookstore-api-node \
    --additional-properties=projectName=bookstore-api

echo ""
echo "==========================================="
echo "Generierung abgeschlossen!"
echo "==========================================="
echo ""
echo "Starten des Servers:"
echo "  cd generated/bookstore-api-node"
echo "  npm install"
echo "  npm start"
echo ""
echo "Server läuft auf: http://localhost:8080"
echo ""
