# Guide d'installation et d'utilisation

## Installation depuis les sources

### Prérequis
- Node.js et npm installés
- Visual Studio Code installé

### Étapes

1. **Cloner le projet**
   ```bash
   cd /Users/oho/Documents/Orange/Dev/Gitlab/oma-hurl-VSCode-pluggin
   ```

2. **Installer vsce (si pas déjà installé)**
   ```bash
   npm install -g @vscode/vsce
   ```

3. **Créer le package VSIX**
   ```bash
   vsce package
   ```
   Cela va créer un fichier `.vsix` (par exemple `hurl-syntax-1.0.0.vsix`)

4. **Installer l'extension dans VSCode**
   - Ouvrir VSCode
   - Aller dans Extensions (Cmd+Shift+X sur macOS, Ctrl+Shift+X sur Windows/Linux)
   - Cliquer sur le menu "..." en haut à droite
   - Choisir "Install from VSIX..."
   - Sélectionner le fichier `.vsix` créé

   Ou en ligne de commande :
   ```bash
   code --install-extension hurl-syntax-1.0.0.vsix
   ```

## Utilisation

### Créer un fichier Hurl

1. Créer un nouveau fichier avec l'extension `.hurl`
2. VSCode détectera automatiquement le langage et appliquera la coloration syntaxique

### Exemples rapides avec les snippets

Tapez les préfixes suivants puis appuyez sur Tab :

- `get` → Crée une requête GET
- `post` → Crée une requête POST avec JSON
- `put` → Crée une requête PUT avec JSON
- `delete` → Crée une requête DELETE
- `query` → Ajoute une section [Query]
- `form` → Ajoute une section [Form]
- `captures` → Ajoute une section [Captures]
- `asserts` → Ajoute une section [Asserts]
- `basicauth` → Ajoute une section [BasicAuth]
- `options` → Ajoute une section [Options]
- `jsonpath` → Ajoute une assertion JSONPath
- `xpath` → Ajoute une assertion XPath
- `var` → Insère une variable {{variable_name}}
- `multiline` → Crée une chaîne multilignes
- `hurl-full` → Crée une requête complète avec capture et assertions

### Exécuter des fichiers Hurl

Pour exécuter vos fichiers Hurl, vous devez avoir Hurl installé sur votre système.

#### Installation de Hurl

**macOS (via Homebrew)**
```bash
brew install hurl
```

**Linux (Debian/Ubuntu)**
```bash
VERSION=6.1.0
curl --location --remote-name https://github.com/Orange-OpenSource/hurl/releases/download/$VERSION/hurl_${VERSION}_amd64.deb
sudo apt update && sudo apt install ./hurl_${VERSION}_amd64.deb
```

**Windows (via Chocolatey)**
```bash
choco install hurl
```

#### Exécuter un fichier

```bash
# Exécuter un fichier simple
hurl test.hurl

# Mode test avec sortie détaillée
hurl --test --verbose test.hurl

# Avec variables
hurl --variable host=api.example.org --variable token=abc123 test.hurl

# Générer un rapport HTML
hurl --test --report-html ./report test.hurl
```

## Structure du projet

```
oma-hurl-VSCode-pluggin/
├── .gitignore                  # Fichiers à ignorer par Git
├── .vscodeignore               # Fichiers à ignorer lors du packaging
├── CHANGELOG.md                # Journal des modifications
├── LICENSE                     # Licence MIT
├── README.md                   # Documentation principale
├── INSTALL.md                  # Ce fichier
├── package.json                # Configuration de l'extension
├── language-configuration.json # Configuration du langage
├── syntaxes/
│   └── hurl.tmLanguage.json   # Grammaire TextMate
├── snippets/
│   └── hurl.json              # Snippets
└── examples/
    └── test.hurl              # Fichiers d'exemples
```

## Développement

### Tester l'extension localement

1. Ouvrir le projet dans VSCode
2. Appuyer sur F5 pour lancer une nouvelle fenêtre VSCode avec l'extension chargée
3. Créer un fichier `.hurl` pour tester la coloration syntaxique

### Modifier la grammaire

1. Éditer `syntaxes/hurl.tmLanguage.json`
2. Recharger la fenêtre VSCode (Cmd+R sur macOS, Ctrl+R sur Windows/Linux)
3. Vérifier les changements dans vos fichiers `.hurl`

### Ajouter des snippets

1. Éditer `snippets/hurl.json`
2. Recharger la fenêtre VSCode
3. Tester les nouveaux snippets

## Publication

### Sur le marketplace VSCode

1. **Créer un compte éditeur**
   - Aller sur https://marketplace.visualstudio.com/manage
   - Se connecter avec un compte Microsoft
   - Créer un éditeur (publisher)

2. **Obtenir un Personal Access Token**
   - Aller sur https://dev.azure.com
   - Créer un PAT avec les droits "Marketplace (Manage)"

3. **Se connecter avec vsce**
   ```bash
   vsce login votre-publisher-name
   ```

4. **Publier**
   ```bash
   vsce publish
   ```

### Mise à jour de version

```bash
# Version patch (1.0.0 -> 1.0.1)
vsce publish patch

# Version minor (1.0.0 -> 1.1.0)
vsce publish minor

# Version major (1.0.0 -> 2.0.0)
vsce publish major
```

## Ressources

- [Documentation Hurl](https://hurl.dev)
- [VSCode Extension API](https://code.visualstudio.com/api)
- [TextMate Grammars](https://macromates.com/manual/en/language_grammars)
- [Scope Naming](https://www.sublimetext.com/docs/scope_naming.html)

## Support

Pour signaler un bug ou proposer une amélioration :
- Créer une issue sur GitHub/GitLab
- Contribuer via une Pull Request/Merge Request
