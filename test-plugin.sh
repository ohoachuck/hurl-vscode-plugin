#!/bin/bash

# Script de test rapide du plugin Hurl

echo "🧪 Test du plugin Hurl VSCode"
echo "=============================="
echo ""

# Vérifier si VSCode est installé
if ! command -v code &> /dev/null
then
    echo "❌ VSCode (code) n'est pas installé ou pas dans le PATH"
    echo "   Installez VSCode depuis https://code.visualstudio.com/"
    exit 1
fi

echo "✅ VSCode détecté"
echo ""

# Créer un fichier de test
TEST_FILE="test-plugin.hurl"
cat > "$TEST_FILE" << 'EOF'
# Test du plugin Hurl VSCode
# Ce fichier teste la coloration syntaxique

# Requête GET simple
GET https://httpbin.org/get
HTTP 200
[Asserts]
status == 200
jsonpath "$.headers" exists

# Requête POST avec JSON
POST https://httpbin.org/post
Content-Type: application/json
{
  "name": "Test Plugin",
  "value": 123,
  "active": true,
  "data": null
}
HTTP 200
[Captures]
json_data: jsonpath "$.json"
[Asserts]
status == 200
jsonpath "$.json.name" == "Test Plugin"
jsonpath "$.json.value" == 123
duration < 2000

# Requête avec variables
GET https://httpbin.org/headers
Authorization: Bearer {{token}}
X-Custom-Header: {{custom_value}}
HTTP 200

# Query Parameters
GET https://httpbin.org/get
[Query]
search: test
limit: 10
offset: 0
HTTP 200

# Form Data
POST https://httpbin.org/post
[Form]
username: admin
password: secret
remember: true
HTTP 200

# Basic Auth
GET https://httpbin.org/basic-auth/user/passwd
[BasicAuth]
user: passwd
HTTP 200

# Options
GET https://httpbin.org/delay/1
[Options]
retry: 3
delay: 100ms
location: true
HTTP 200

# Multiline JSON
POST https://httpbin.org/post
Content-Type: application/json
```json
{
  "users": [
    {
      "id": 1,
      "name": "Alice"
    },
    {
      "id": 2,
      "name": "Bob"
    }
  ]
}
```
HTTP 200

# XPath assertion
GET https://httpbin.org/html
HTTP 200
[Asserts]
xpath "//h1" exists
xpath "string(//title)" contains "Herman"

# Test de filtres
GET https://httpbin.org/base64/SGVsbG8gV29ybGQh
HTTP 200
[Asserts]
body decode "base64" == "Hello World!"

# Capture avec regex
GET https://httpbin.org/html
HTTP 200
[Captures]
title: regex "<title>(.*)</title>"
[Asserts]
variable "title" exists

# Test de hash
GET https://httpbin.org/bytes/100
HTTP 200
[Asserts]
bytes count == 100
sha256 exists

# Cookies
GET https://httpbin.org/cookies/set/session/abc123
HTTP 302
[Captures]
session_cookie: cookie "session"

GET https://httpbin.org/cookies
HTTP 200
[Asserts]
jsonpath "$.cookies.session" == "abc123"
EOF

echo "📝 Fichier de test créé: $TEST_FILE"
echo ""

# Ouvrir le fichier dans VSCode
echo "🚀 Ouverture du fichier dans VSCode..."
code "$TEST_FILE"

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Fichier ouvert avec succès!"
    echo ""
    echo "🎨 Vérifications à faire dans VSCode:"
    echo ""
    echo "1. La coloration syntaxique est-elle appliquée ?"
    echo "   - Les méthodes HTTP (GET, POST) doivent être colorées"
    echo "   - Les sections [Query], [Form], [Asserts] doivent être colorées"
    echo "   - Les variables {{token}} doivent être colorées"
    echo "   - Les commentaires # doivent être colorés"
    echo ""
    echo "2. Le langage est-il détecté ?"
    echo "   - En bas à droite, vous devez voir 'Hurl'"
    echo "   - Sinon, cliquez dessus et sélectionnez 'Hurl'"
    echo ""
    echo "3. Les snippets fonctionnent-ils ?"
    echo "   - Tapez 'get' puis Tab"
    echo "   - Tapez 'post' puis Tab"
    echo "   - Tapez 'asserts' puis Tab"
    echo ""
    echo "4. L'auto-complétion fonctionne-t-elle ?"
    echo "   - Tapez '{' → doit se fermer automatiquement en '}'"
    echo "   - Tapez '[' → doit se fermer automatiquement en ']'"
    echo ""
    echo "💡 Pour tester l'exécution (si Hurl est installé):"
    echo "   hurl $TEST_FILE"
    echo ""
    echo "📚 Documentation:"
    echo "   - README.md : Documentation complète"
    echo "   - QUICKSTART.md : Guide de démarrage rapide"
    echo "   - SUMMARY.md : Résumé des fonctionnalités"
    echo ""
else
    echo "❌ Erreur lors de l'ouverture du fichier"
    exit 1
fi

echo "🎉 Test terminé!"
