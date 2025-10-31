# Exemples de fichiers Hurl

# Test d'API simple
GET https://api.example.org/health
HTTP 200

# Requête POST avec authentification et JSON
POST https://api.example.org/users
Authorization: Bearer {{token}}
Content-Type: application/json
{
  "name": "Alice",
  "email": "alice@example.org",
  "age": 30
}
HTTP 201
[Captures]
user_id: jsonpath "$.id"
[Asserts]
status == 201
jsonpath "$.name" == "Alice"
jsonpath "$.email" contains "@example.org"

# Utilisation d'une variable capturée
GET https://api.example.org/users/{{user_id}}
HTTP 200
[Asserts]
jsonpath "$.id" == {{user_id}}

# Requête avec Query Parameters
GET https://api.example.org/search
[Query]
q: hurl test
limit: 10
offset: 0
HTTP 200
[Asserts]
jsonpath "$.results" count > 0

# Requête avec Form Data
POST https://api.example.org/login
[Form]
username: admin
password: secret123
HTTP 302
[Captures]
session_cookie: cookie "SESSIONID"

# Test avec XML
POST https://api.example.org/soap
Content-Type: text/xml
```xml
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <m:GetStockPrice xmlns:m="http://www.example.org/stock">
      <m:StockName>IBM</m:StockName>
    </m:GetStockPrice>
  </soap:Body>
</soap:Envelope>
```
HTTP 200
[Asserts]
xpath "//m:Price" exists

# Test de performance
GET https://api.example.org/fast-endpoint
HTTP 200
[Asserts]
duration < 1000  # Doit répondre en moins de 1 seconde

# Test avec GraphQL
POST https://api.example.org/graphql
Content-Type: application/json
```graphql
{
  user(id: "123") {
    name
    email
    posts {
      title
      date
    }
  }
}
```
HTTP 200
[Asserts]
jsonpath "$.data.user.name" exists

# Requête avec Options
GET https://api.example.org/data
[Options]
retry: 3
delay: 100ms
location: true
HTTP 200

# Test avec Basic Auth
GET https://api.example.org/protected
[BasicAuth]
john: secret
HTTP 200

# Multipart Form Data
POST https://api.example.org/upload
[Multipart]
file1: file,image.png;
description: Mon fichier image
HTTP 201

# Test avec capture multiple
GET https://api.example.org/config
HTTP 200
[Captures]
api_key: jsonpath "$.config.api_key"
api_url: jsonpath "$.config.api_url"
timeout: jsonpath "$.config.timeout"

# Utilisation de filtres
GET https://api.example.org/users
HTTP 200
[Asserts]
jsonpath "$.users[*].email" count > 5
jsonpath "$.users[0].name" toInt == 0  # doit échouer car c'est une string
header "Content-Type" contains "json"

# Test avec regex
GET https://api.example.org/version
HTTP 200
[Asserts]
body matches "^v[0-9]+\\.[0-9]+\\.[0-9]+$"

# Test de hash
GET https://api.example.org/download/file.tar.gz
HTTP 200
[Asserts]
sha256 == hex,039058c6f2c0cb492c533b0a4d14ef77cc0f78abccced5287d84a1a2011cfb81;
