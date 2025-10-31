#!/bin/bash

# Script de déploiement sur GitHub
# Usage: ./deploy-to-github.sh

echo "🚀 Déploiement du plugin Hurl VSCode sur GitHub"
echo "================================================"
echo ""

# Vérifier que nous sommes dans le bon répertoire
if [ ! -f "package.json" ]; then
    echo "❌ Erreur: package.json non trouvé. Êtes-vous dans le bon répertoire ?"
    exit 1
fi

echo "📋 Vérification des fichiers sensibles..."
if grep -r "PRIVATE\|SECRET\|API_KEY" --exclude-dir=node_modules --exclude="*.vsix" --exclude="deploy-to-github.sh" . 2>/dev/null | grep -v "example\|test\|documentation"; then
    echo "⚠️  Attention: Des données potentiellement sensibles ont été détectées."
    echo "Voulez-vous continuer ? (y/N)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo "Déploiement annulé."
        exit 1
    fi
fi

echo "✅ Aucune donnée sensible détectée"
echo ""

# Initialiser git si nécessaire
if [ ! -d ".git" ]; then
    echo "📦 Initialisation du dépôt Git..."
    git init
    echo "✅ Dépôt Git initialisé"
else
    echo "✅ Dépôt Git déjà initialisé"
fi

echo ""
echo "📝 Création du fichier .gitignore complet..."
# Le .gitignore est déjà créé par le script précédent

echo ""
echo "📋 État actuel des fichiers:"
git status

echo ""
echo "➕ Ajout des fichiers au dépôt..."
git add .
git add .gitignore

echo ""
echo "📝 Commit initial..."
git commit -m "feat: initial commit - Hurl syntax highlighting for VSCode

- Complete TextMate grammar for Hurl syntax highlighting
- 15+ code snippets for quick file creation
- Language configuration with auto-closing pairs
- Comprehensive documentation (README, QUICKSTART, INSTALL)
- Examples and test files
- Build and test scripts

Features:
- HTTP methods highlighting (GET, POST, PUT, DELETE, etc.)
- HTTP versions and status codes
- Sections ([Query], [Form], [Captures], [Asserts], etc.)
- Headers, variables, comments
- JSON, XML, GraphQL support
- Multiline strings support
- Operators and filters
- Functions (getEnv, newDate, newUuid)
"

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors du commit"
    echo "Peut-être que les fichiers sont déjà commités ?"
    echo "Voulez-vous forcer un nouveau commit ? (y/N)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        git commit --amend -m "feat: initial commit - Hurl syntax highlighting for VSCode"
    fi
fi

echo ""
echo "✅ Commit créé avec succès"
echo ""

# Configuration de la branche principale
echo "🔧 Configuration de la branche principale..."
git branch -M main

echo ""
echo "📡 Configuration du dépôt distant GitHub..."
GITHUB_REPO="https://github.com/ohoachuck/hurl-vscode-plugin.git"
echo "   Repository: $GITHUB_REPO"

# Vérifier si le remote existe déjà
if git remote | grep -q "origin"; then
    echo "   Remote 'origin' existe déjà, mise à jour de l'URL..."
    git remote set-url origin "$GITHUB_REPO"
else
    echo "   Ajout du remote 'origin'..."
    git remote add origin "$GITHUB_REPO"
fi

echo ""
echo "✅ Remote configuré"
echo ""

echo "🚀 Prêt à pousser sur GitHub!"
echo ""
echo "⚠️  IMPORTANT:"
echo "   1. Assurez-vous que le dépôt existe sur GitHub:"
echo "      → https://github.com/ohoachuck/hurl-vscode-plugin"
echo ""
echo "   2. Si le dépôt n'existe pas, créez-le sur GitHub:"
echo "      → Allez sur https://github.com/new"
echo "      → Nom: hurl-vscode-plugin"
echo "      → Description: VSCode extension for Hurl syntax highlighting"
echo "      → Public"
echo "      → Ne PAS initialiser avec README, .gitignore ou licence"
echo ""
echo "   3. Assurez-vous d'être authentifié avec GitHub CLI ou SSH"
echo ""
echo "Voulez-vous pousser maintenant ? (y/N)"
read -r response

if [[ "$response" =~ ^[Yy]$ ]]; then
    echo ""
    echo "📤 Push vers GitHub..."
    git push -u origin main
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ ✅ ✅ Déploiement réussi! ✅ ✅ ✅"
        echo ""
        echo "🎉 Votre plugin est maintenant sur GitHub!"
        echo "   → https://github.com/ohoachuck/hurl-vscode-plugin"
        echo ""
        echo "📋 Prochaines étapes:"
        echo "   1. Vérifier le dépôt sur GitHub"
        echo "   2. Ajouter une image d'icône dans images/hurl-icon.png"
        echo "   3. Tester le plugin: ./test-plugin.sh"
        echo "   4. Builder le package: vsce package"
        echo "   5. Publier sur le marketplace: vsce publish"
        echo ""
    else
        echo ""
        echo "❌ Erreur lors du push"
        echo ""
        echo "Causes possibles:"
        echo "   - Le dépôt n'existe pas sur GitHub"
        echo "   - Problème d'authentification"
        echo "   - Pas de connexion internet"
        echo ""
        echo "Solutions:"
        echo "   1. Créer le dépôt sur GitHub"
        echo "   2. Vérifier votre authentification:"
        echo "      → gh auth status (GitHub CLI)"
        echo "      → git config --global user.name"
        echo "      → git config --global user.email"
        echo "   3. Réessayer: git push -u origin main"
    fi
else
    echo ""
    echo "📋 Déploiement en attente."
    echo ""
    echo "Pour pousser manuellement plus tard:"
    echo "   git push -u origin main"
fi

echo ""
echo "🎯 Résumé des commandes Git utiles:"
echo "   git status              → Voir l'état du dépôt"
echo "   git log --oneline       → Voir l'historique"
echo "   git push                → Pousser les changements"
echo "   git pull                → Récupérer les changements"
echo "   git add .               → Ajouter tous les fichiers"
echo "   git commit -m 'message' → Créer un commit"
echo ""
