#!/bin/bash

# Generate all servers

set -e

echo "==========================================="
echo "Design-First Lab: Code-Generator (Alle)"
echo "==========================================="

echo ""
echo "Generiere Node.js Server..."
openapi-generator generate \
    -i openapi.yaml \
    -g nodejs-express \
    -o ./generated/bookstore-api-node \
    --additional-properties=projectName=bookstore-api

echo ""
echo "Generiere PHP Server..."
openapi-generator generate \
    -i openapi.yaml \
    -g php-symfony \
    -o ./generated/bookstore-api-php \
    --additional-properties=projectName=bookstore-api

echo ""
echo "Generiere C# Server..."
openapi-generator generate \
    -i openapi.yaml \
    -g aspnetcore \
    -o ./generated/bookstore-api-csharp \
    --additional-properties=targetFramework=net8.0

echo ""
echo "==========================================="
echo "Alle Generatoren abgeschlossen!"
echo "==========================================="
echo ""
echo "Verzeichnisse:"
echo "  - generated/bookstore-api-node"
echo "  - generated/bookstore-api-php"
echo "  - generated/bookstore-api-csharp"
echo ""
