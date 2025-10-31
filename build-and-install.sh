#!/bin/bash

# Script de build et installation du plugin Hurl pour VSCode

echo "🚀 Build et installation du plugin Hurl VSCode"
echo "=============================================="
echo ""

# Vérifier si vsce est installé
if ! command -v vsce &> /dev/null
then
    echo "❌ vsce n'est pas installé. Installation..."
    npm install -g @vscode/vsce
    if [ $? -ne 0 ]; then
        echo "❌ Erreur lors de l'installation de vsce"
        exit 1
    fi
    echo "✅ vsce installé avec succès"
else
    echo "✅ vsce est déjà installé"
fi

echo ""
echo "📦 Création du package VSIX..."

# Créer le package
vsce package

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de la création du package"
    exit 1
fi

echo "✅ Package créé avec succès"
echo ""

# Trouver le fichier .vsix créé
VSIX_FILE=$(ls -t *.vsix 2>/dev/null | head -n 1)

if [ -z "$VSIX_FILE" ]; then
    echo "❌ Aucun fichier .vsix trouvé"
    exit 1
fi

echo "📌 Fichier trouvé: $VSIX_FILE"
echo ""
echo "🔧 Installation dans VSCode..."

# Installer l'extension
code --install-extension "$VSIX_FILE" --force

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors de l'installation de l'extension"
    exit 1
fi

echo ""
echo "✅ Extension installée avec succès!"
echo ""
echo "📝 Pour utiliser l'extension:"
echo "   1. Redémarrer VSCode"
echo "   2. Créer un fichier avec l'extension .hurl"
echo "   3. La coloration syntaxique sera appliquée automatiquement"
echo ""
echo "💡 Essayez les snippets:"
echo "   - Tapez 'get' puis Tab pour une requête GET"
echo "   - Tapez 'post' puis Tab pour une requête POST"
echo "   - Tapez 'hurl-full' puis Tab pour un exemple complet"
echo ""
echo "🎉 Terminé!"
