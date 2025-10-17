#!/bin/bash

# Script d'aide pour configuration finale de KenCoder
# Ce script ouvre Xcode et affiche les instructions

clear

cat << 'EOF'
╔══════════════════════════════════════════════════════════════╗
║     🚀 KENCODER - CONFIGURATION FINALE (2 MINUTES)          ║
╚══════════════════════════════════════════════════════════════╝

┌──────────────────────────────────────────────────────────────┐
│ ⚠️  PROBLÈME ACTUEL                                          │
└──────────────────────────────────────────────────────────────┘

Erreurs que vous voyez :
❌ "Erreur lors de l'ouverture du fichier: permissionDenied"
❌ "Unable to display save panel"

CAUSE : Le fichier kencoder.entitlements existe mais n'est
        PAS ajouté au projet Xcode.

┌──────────────────────────────────────────────────────────────┐
│ ✅ CE QUI VIENT D'ÊTRE CORRIGÉ                               │
└──────────────────────────────────────────────────────────────┘

✅ Fenêtre Préférences a maintenant des boutons de contrôle
✅ Icône de l'app s'affiche dans l'interface (WelcomeView)
✅ Composant AppIconView créé (compatible iOS 26+)
✅ AppIconBackup.imageset créé pour fallback

┌──────────────────────────────────────────────────────────────┐
│ 📋 CE QU'IL VOUS RESTE À FAIRE (1 ACTION)                   │
└──────────────────────────────────────────────────────────────┘

Je vais ouvrir Xcode dans 5 secondes...

Une fois Xcode ouvert :

1️⃣  Dans le Project Navigator (panneau GAUCHE)
    Faites un CLIC DROIT sur le dossier bleu "kencoder"
    
2️⃣  Cliquez sur "Add Files to 'kencoder'..."
    
3️⃣  Dans le dialogue :
    • Naviguez vers : kencoder/
    • Sélectionnez : kencoder.entitlements
    • ✅ COCHEZ "Copy items if needed"
    • ✅ COCHEZ target "kencoder"
    • Cliquez "Add"
    
4️⃣  Vérifiez Signing & Capabilities :
    • Cliquez sur projet "kencoder" (icône bleue en haut)
    • Target "kencoder" → Onglet "Signing & Capabilities"
    • Vérifiez :
      ✅ App Sandbox activé
      ✅ File Access → User Selected Files → READ/WRITE
    
5️⃣  Clean + Rebuild :
    • Product → Clean Build Folder (⌘⇧K)
    • Product → Build (⌘B)
    • Product → Run (⌘R)

┌──────────────────────────────────────────────────────────────┐
│ 🎯 RÉSULTAT ATTENDU                                          │
└──────────────────────────────────────────────────────────────┘

Après ces étapes :
✅ ⌘O ouvrira un fichier (dialogue fonctionnel)
✅ ⌘S sauvera un fichier (dialogue fonctionnel)
✅ ⌘, ouvrira les préférences (avec boutons de contrôle)
✅ Plus d'erreurs "permissionDenied"
✅ Icône visible dans le Dock ET dans l'interface

EOF

echo ""
echo "Appuyez sur ENTRÉE pour ouvrir Xcode..."
read

echo "🚀 Ouverture de Xcode..."
open kencoder.xcodeproj

sleep 2

cat << 'EOF'

┌──────────────────────────────────────────────────────────────┐
│ 📚 GUIDES DISPONIBLES                                        │
└──────────────────────────────────────────────────────────────┘

Si vous avez besoin de plus de détails :

📄 LISEZ-MOI-DABORD.md     → Le plus simple
📄 URGENCE.md              → Détaillé avec troubleshooting  
📄 INSTRUCTIONS_XCODE.md   → Guide complet
📄 RESUME_FINAL_COMPLET.md → Vue d'ensemble

EOF

echo ""
echo "✅ Xcode devrait être ouvert."
echo ""
echo "Suivez les 5 étapes ci-dessus et tout fonctionnera ! 🎉"
echo ""

