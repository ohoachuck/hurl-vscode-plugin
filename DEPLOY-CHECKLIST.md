# ✅ Checklist de déploiement GitHub

## 📋 Avant de déployer

- [x] ✅ Vérification des données sensibles → Aucune détectée
- [x] ✅ .gitignore configuré
- [x] ✅ package.json mis à jour avec le bon repository
- [x] ✅ Scripts de déploiement créés
- [ ] 🔲 Image d'icône ajoutée dans `images/hurl-icon.png` (optionnel mais recommandé)

## 🚀 Étapes de déploiement

### 1. Créer le dépôt sur GitHub

➡️ Allez sur https://github.com/new

**Configuration du dépôt:**
- **Repository name:** `hurl-vscode-plugin`
- **Description:** `VSCode extension for Hurl syntax highlighting`
- **Visibility:** Public ✅
- **⚠️ IMPORTANT:** Ne cochez AUCUNE case ci-dessous:
  - ❌ Add a README file
  - ❌ Add .gitignore
  - ❌ Choose a license

Cliquez sur **Create repository**

### 2. Déployer le code

Deux options:

#### Option A : Script automatique (recommandé)
```bash
cd /Users/oho/Documents/Orange/Dev/Gitlab/oma-hurl-VSCode-pluggin
./deploy-to-github.sh
```

Le script va:
1. Initialiser Git si nécessaire
2. Créer le commit initial
3. Configurer le remote GitHub
4. Pousser le code

#### Option B : Commandes manuelles
```bash
cd /Users/oho/Documents/Orange/Dev/Gitlab/oma-hurl-VSCode-pluggin

# Initialiser Git
git init
git branch -M main

# Ajouter les fichiers
git add .

# Créer le commit
git commit -m "feat: initial commit - Hurl syntax highlighting for VSCode"

# Ajouter le remote
git remote add origin https://github.com/ohoachuck/hurl-vscode-plugin.git

# Pousser
git push -u origin main
```

### 3. Vérifier le déploiement

➡️ Allez sur https://github.com/ohoachuck/hurl-vscode-plugin

Vous devriez voir:
- ✅ Tous les fichiers du projet
- ✅ Le README.md affiché
- ✅ La licence MIT
- ✅ Les dossiers: syntaxes/, snippets/, examples/, images/

## 📝 Après le déploiement

### 1. Ajouter des badges au README (optionnel)

Vous pouvez ajouter en haut du README.md:
```markdown
# Hurl Syntax Highlighting

[![Version](https://img.shields.io/github/v/release/ohoachuck/hurl-vscode-plugin)](https://github.com/ohoachuck/hurl-vscode-plugin/releases)
[![License](https://img.shields.io/github/license/ohoachuck/hurl-vscode-plugin)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/ohoachuck/hurl-vscode-plugin)](https://github.com/ohoachuck/hurl-vscode-plugin/stargazers)
```

### 2. Créer une release (optionnel)

Sur GitHub:
1. Aller dans **Releases** → **Create a new release**
2. Tag: `v1.0.0`
3. Title: `v1.0.0 - Initial Release`
4. Description: Copier le contenu de CHANGELOG.md
5. Attacher le fichier `hurl-syntax-1.0.0.vsix`
6. Publier

### 3. Configurer GitHub Pages (optionnel)

Pour héberger la documentation:
1. Settings → Pages
2. Source: Deploy from a branch
3. Branch: main / docs
4. Save

## 🎯 Étapes suivantes

### À faire immédiatement:
- [ ] Créer le dépôt sur GitHub
- [ ] Lancer `./deploy-to-github.sh`
- [ ] Vérifier que tout est en ligne

### À faire ensuite:
- [ ] Ajouter une icône `images/hurl-icon.png` (128x128px)
- [ ] Tester le plugin: `./test-plugin.sh`
- [ ] Créer une release v1.0.0
- [ ] Publier sur le VSCode Marketplace (voir INSTALL.md)

### Améliorations futures:
- [ ] Ajouter des tests automatisés
- [ ] Ajouter CI/CD (GitHub Actions)
- [ ] Créer une documentation plus détaillée
- [ ] Ajouter plus d'exemples
- [ ] Créer un changelog automatique

## 🔧 Commandes Git utiles

```bash
# Voir l'état
git status

# Voir les commits
git log --oneline

# Voir les remotes
git remote -v

# Mettre à jour
git add .
git commit -m "docs: update documentation"
git push

# Créer une branche
git checkout -b feature/nouvelle-fonctionnalite

# Fusionner
git checkout main
git merge feature/nouvelle-fonctionnalite
git push
```

## ❓ Problèmes courants

### Le push échoue avec "authentication failed"
```bash
# Configurer Git avec votre email GitHub
git config --global user.name "votre-nom"
git config --global user.email "votre-email@example.com"

# Ou utiliser GitHub CLI
gh auth login
```

### Le dépôt existe déjà
```bash
# Si vous avez déjà créé le dépôt avec des fichiers
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### Erreur "remote origin already exists"
```bash
# Mettre à jour l'URL
git remote set-url origin https://github.com/ohoachuck/hurl-vscode-plugin.git
```

## 📚 Ressources

- [GitHub Docs](https://docs.github.com)
- [Git Cheat Sheet](https://training.github.com/downloads/github-git-cheat-sheet/)
- [VSCode Marketplace](https://marketplace.visualstudio.com/manage/publishers/)

---

**Prêt à déployer ? Lancez `./deploy-to-github.sh` ! 🚀**
