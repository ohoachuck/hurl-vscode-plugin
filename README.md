# Hurl Syntax Highlighting

Extension VSCode pour la coloration syntaxique des fichiers [Hurl](https://hurl.dev).

## Fonctionnalités

- 🎨 Coloration syntaxique complète pour les fichiers `.hurl`
- 📝 Support des méthodes HTTP (GET, POST, PUT, DELETE, etc.)
- 🔧 Coloration des sections spéciales ([Query], [Form], [Asserts], etc.)
- 💬 Support des commentaires
- 📦 Snippets pour accélérer l'écriture de requêtes

## À propos de Hurl

Hurl est un outil en ligne de commande qui exécute des requêtes HTTP définies dans un format texte simple. 
Il peut chaîner des requêtes, capturer des valeurs et évaluer des requêtes sur les en-têtes et le corps de la réponse.

## Installation

1. Ouvrez VSCode
2. Allez dans Extensions (Ctrl+Shift+X)
3. Recherchez "Hurl Syntax Highlighting"
4. Cliquez sur "Install"

## Utilisation

Créez un fichier avec l'extension `.hurl` et commencez à écrire vos requêtes HTTP :

```hurl
# Mon premier fichier Hurl
GET https://example.org/api/users
HTTP 200
[Asserts]
jsonpath "$.users" count > 0
```

## Exemples

### Requête GET simple
```hurl
GET https://example.org/api/health
HTTP 200
```

### Requête POST avec JSON
```hurl
POST https://example.org/api/users
Content-Type: application/json
{
  "name": "John Doe",
  "email": "john@example.com"
}
HTTP 201
```

### Captures et assertions
```hurl
GET https://example.org/api/token
HTTP 200
[Captures]
token: jsonpath "$.access_token"

POST https://example.org/api/data
Authorization: Bearer {{token}}
HTTP 200
[Asserts]
status == 200
jsonpath "$.success" == true
```

## Liens utiles

- [Documentation Hurl](https://hurl.dev)
- [GitHub Hurl](https://github.com/Orange-OpenSource/hurl)

## Contribuer

Les contributions sont les bienvenues ! N'hésitez pas à ouvrir une issue ou une pull request.

## Licence

MIT
