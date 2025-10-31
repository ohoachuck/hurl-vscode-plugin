# Quick Start Guide

## Installation rapide

```bash
# Se déplacer dans le dossier du projet
cd /Users/oho/Documents/Orange/Dev/Gitlab/oma-hurl-VSCode-pluggin

# Lancer le script d'installation
./build-and-install.sh
```

Ou manuellement :

```bash
# Installer vsce si nécessaire
npm install -g @vscode/vsce

# Créer le package
vsce package

# Installer dans VSCode
code --install-extension hurl-syntax-1.0.0.vsix
```

## Test rapide

1. Ouvrez VSCode
2. Créez un nouveau fichier `test.hurl`
3. Copiez-collez ce code :

```hurl
# Test API
GET https://httpbin.org/get
HTTP 200
[Asserts]
status == 200
jsonpath "$.headers" exists

# Test POST
POST https://httpbin.org/post
Content-Type: application/json
{
  "name": "Test",
  "value": 123
}
HTTP 200
[Captures]
data: jsonpath "$.json"
[Asserts]
jsonpath "$.json.name" == "Test"
```

4. Vous devriez voir la coloration syntaxique appliquée !

## Tester les snippets

Dans votre fichier `.hurl`, tapez :
- `get` + Tab → Crée une requête GET
- `post` + Tab → Crée une requête POST
- `asserts` + Tab → Crée une section Asserts
- `captures` + Tab → Crée une section Captures

## Exécuter le fichier

Si vous avez Hurl installé :

```bash
# Exécuter le fichier
hurl test.hurl

# En mode test avec verbose
hurl --test --verbose test.hurl
```

## Vérifier que l'extension est chargée

1. Ouvrez VSCode
2. Allez dans Extensions (Cmd+Shift+X / Ctrl+Shift+X)
3. Cherchez "Hurl"
4. Vous devriez voir "Hurl Syntax Highlighting"

## Problèmes courants

### L'extension n'apparaît pas
- Redémarrez VSCode complètement
- Vérifiez que le fichier a bien l'extension `.hurl`

### Pas de coloration syntaxique
- Vérifiez en bas à droite de VSCode que le langage est bien "Hurl"
- Si ce n'est pas le cas, cliquez dessus et sélectionnez "Hurl"

### Les snippets ne fonctionnent pas
- Assurez-vous que vous êtes dans un fichier `.hurl`
- Tapez le préfixe complet puis appuyez sur Tab (pas Entrée)

## Désinstallation

```bash
code --uninstall-extension votre-nom.hurl-syntax
```

Ou via l'interface VSCode :
1. Allez dans Extensions
2. Cherchez "Hurl Syntax Highlighting"
3. Cliquez sur l'icône d'engrenage → Uninstall
