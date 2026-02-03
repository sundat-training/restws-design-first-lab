#!/bin/bash

# Generate C# (ASP.NET Core) Server from OpenAPI Spec

set -e

echo "==========================================="
echo "Design-First Lab: C# Code-Generator"
echo "==========================================="

# Prüfen ob openapi-generator-cli installiert ist
if ! command -v openapi-generator &> /dev/null; then
    echo "Installiere openapi-generator-cli..."
    npm install -g @openapitools/openapi-generator-cli
fi

echo ""
echo "Generiere C# ASP.NET Core Server..."
echo ""

# Code generieren
openapi-generator generate \
    -i openapi.yaml \
    -g aspnetcore \
    -o ./generated/bookstore-api-csharp \
    --additional-properties=targetFramework=net8.0,optionalProjectFile=true

echo ""
echo "==========================================="
echo "Generierung abgeschlossen!"
echo "==========================================="
echo ""
echo "Starten des Servers:"
echo "  cd generated/bookstore-api-csharp"
echo "  dotnet restore"
echo "  dotnet run"
echo ""
echo "Server läuft auf: http://localhost:8080"
echo ""
