# Contributing to Hurl VSCode Extension

Merci de votre intérêt pour contribuer au plugin VSCode pour Hurl !

## 🛠️ Configuration de l'environnement de développement

### Prérequis
- Node.js 14 ou supérieur
- npm ou yarn
- Visual Studio Code
- Git

### Installation

```bash
# Cloner le repository
git clone <votre-repo>
cd oma-hurl-VSCode-pluggin

# Rien à installer pour un plugin de syntaxe pure
# Mais si vous voulez builder le VSIX :
npm install -g @vscode/vsce
```

## 📂 Structure du projet

```
oma-hurl-VSCode-pluggin/
├── .gitignore                    # Git ignore
├── .vscodeignore                 # Fichiers exclus du package VSIX
├── CHANGELOG.md                  # Journal des modifications
├── CONTRIBUTING.md               # Ce fichier
├── INSTALL.md                    # Guide d'installation
├── LICENSE                       # Licence MIT
├── QUICKSTART.md                 # Guide de démarrage rapide
├── README.md                     # Documentation principale
├── build-and-install.sh          # Script d'installation automatique
├── package.json                  # Métadonnées de l'extension
├── language-configuration.json   # Configuration du langage (brackets, comments, etc.)
├── syntaxes/
│   └── hurl.tmLanguage.json     # Grammaire TextMate (coloration syntaxique)
├── snippets/
│   └── hurl.json                # Snippets de code
└── examples/
    └── test.hurl                # Fichiers d'exemples
```

## 🎨 Modifier la coloration syntaxique

La coloration syntaxique est définie dans `syntaxes/hurl.tmLanguage.json`.

### Structure de base

```json
{
  "patterns": [
    { "include": "#comments" },
    { "include": "#http-method" }
  ],
  "repository": {
    "comments": {
      "patterns": [
        {
          "name": "comment.line.number-sign.hurl",
          "match": "#.*$"
        }
      ]
    }
  }
}
```

### Ajouter une nouvelle règle

1. Ouvrir `syntaxes/hurl.tmLanguage.json`
2. Ajouter votre pattern dans `repository`
3. Inclure le pattern dans `patterns` au niveau racine
4. Tester dans VSCode (F5 pour lancer une instance de debug)

### Scopes disponibles

Les scopes suivent la convention TextMate :
- `keyword.control` - Mots-clés de contrôle
- `entity.name` - Noms d'entités (sections, etc.)
- `string.quoted` - Chaînes de caractères
- `comment.line` - Commentaires
- `constant.numeric` - Nombres
- `variable.other` - Variables

[Liste complète des scopes](https://www.sublimetext.com/docs/scope_naming.html)

## ✂️ Ajouter des snippets

Les snippets sont dans `snippets/hurl.json`.

### Format d'un snippet

```json
{
  "Nom du snippet": {
    "prefix": "prefixe-a-taper",
    "body": [
      "ligne 1 ${1:placeholder}",
      "ligne 2 ${2:autre-placeholder}",
      "$0"
    ],
    "description": "Description du snippet"
  }
}
```

### Variables disponibles dans les snippets

- `${1:placeholder}` - Premier point d'arrêt Tab
- `${2:autre}` - Deuxième point d'arrêt Tab
- `$0` - Position finale du curseur
- `${1|choix1,choix2|}` - Menu de sélection

## 🧪 Tester les modifications

### Méthode 1 : Mode Debug (Recommandé)

1. Ouvrir le projet dans VSCode
2. Appuyer sur **F5**
3. Une nouvelle fenêtre VSCode s'ouvre avec l'extension chargée
4. Créer un fichier `.hurl` pour tester
5. Les modifications dans la grammaire nécessitent un rechargement (**Cmd+R** / **Ctrl+R**)

### Méthode 2 : Installation manuelle

```bash
# Builder et installer
./build-and-install.sh

# Redémarrer VSCode
```

### Méthode 3 : Test unitaire de la grammaire

Vous pouvez utiliser `vscode-tmgrammar-test` :

```bash
npm install -g vscode-tmgrammar-test

# Créer un fichier de test
echo "GET https://example.org" > test.hurl

# Tester
vscode-tmgrammar-test -s source.hurl -g syntaxes/hurl.tmLanguage.json test.hurl
```

## 📝 Conventions de code

### Commits

Utilisez les préfixes suivants :
- `feat:` - Nouvelle fonctionnalité
- `fix:` - Correction de bug
- `docs:` - Documentation
- `style:` - Formatage, pas de changement de code
- `refactor:` - Refactoring
- `test:` - Ajout de tests
- `chore:` - Maintenance

Exemple :
```
feat: ajouter support des requêtes PATCH
fix: corriger la coloration des variables
docs: mettre à jour le README
```

### Nommage

- Scopes TextMate : `category.subcategory.language`
- Fichiers : `kebab-case.extension`
- Snippets : Descriptions claires en français ou anglais

## 🐛 Signaler un bug

1. Vérifier que le bug n'a pas déjà été signalé
2. Créer une issue avec :
   - Titre clair
   - Description du problème
   - Étapes pour reproduire
   - Version de VSCode
   - Exemple de code Hurl problématique
   - Capture d'écran si pertinent

## 💡 Proposer une fonctionnalité

1. Créer une issue "Feature Request"
2. Décrire la fonctionnalité souhaitée
3. Expliquer le cas d'usage
4. Proposer une implémentation si possible

## 🚀 Soumettre une Pull Request

1. Fork le projet
2. Créer une branche (`git checkout -b feature/ma-fonctionnalite`)
3. Faire vos modifications
4. Tester localement
5. Commit (`git commit -am 'feat: ajouter ma fonctionnalité'`)
6. Push (`git push origin feature/ma-fonctionnalite`)
7. Créer une Pull Request

### Checklist PR

- [ ] Code testé localement
- [ ] Pas de régression sur les fonctionnalités existantes
- [ ] Documentation mise à jour si nécessaire
- [ ] CHANGELOG.md mis à jour
- [ ] Exemples ajoutés dans `examples/` si pertinent
- [ ] Screenshots ajoutés si changement visuel

## 📚 Ressources utiles

### Documentation VSCode
- [Extension API](https://code.visualstudio.com/api)
- [Language Extensions](https://code.visualstudio.com/api/language-extensions/overview)
- [Syntax Highlight Guide](https://code.visualstudio.com/api/language-extensions/syntax-highlight-guide)

### TextMate
- [Language Grammars](https://macromates.com/manual/en/language_grammars)
- [Scope Naming](https://www.sublimetext.com/docs/scope_naming.html)

### Hurl
- [Documentation Hurl](https://hurl.dev)
- [Spécification du format](https://hurl.dev/docs/hurl-file.html)
- [Hurl sur GitHub](https://github.com/Orange-OpenSource/hurl)

### Outils
- [VSCode Extension Generator](https://code.visualstudio.com/api/get-started/your-first-extension)
- [vsce - Extension Manager](https://github.com/microsoft/vscode-vsce)
- [TextMate Language Grammars](https://github.com/textmate/textmate)

## 🎓 Apprendre les grammaires TextMate

### Tutoriel rapide

1. **Match simple**
   ```json
   {
     "name": "keyword.control.hurl",
     "match": "\\b(GET|POST)\\b"
   }
   ```

2. **Capture groups**
   ```json
   {
     "match": "(GET)\\s+(https?://[^\\s]+)",
     "captures": {
       "1": { "name": "keyword.control.hurl" },
       "2": { "name": "string.other.url.hurl" }
     }
   }
   ```

3. **Begin/End**
   ```json
   {
     "begin": "\\{",
     "end": "\\}",
     "name": "meta.block.json.hurl",
     "patterns": [
       { "include": "source.json" }
     ]
   }
   ```

## 📊 Versioning

Le projet suit [Semantic Versioning](https://semver.org/) :
- **Major** (1.0.0) : Changements incompatibles
- **Minor** (0.1.0) : Nouvelles fonctionnalités compatibles
- **Patch** (0.0.1) : Corrections de bugs

## 📜 Licence

Ce projet est sous licence MIT - voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 🙏 Remerciements

- L'équipe [Hurl](https://hurl.dev) pour cet excellent outil
- La communauté VSCode
- Tous les contributeurs

## 💬 Questions ?

N'hésitez pas à :
- Ouvrir une issue
- Rejoindre les discussions
- Contacter les mainteneurs

---

Merci de contribuer ! 🎉
