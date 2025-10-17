# 🔧 INSTRUCTIONS IMPORTANTES POUR XCODE

## ⚠️ ÉTAPES OBLIGATOIRES DANS XCODE

Le fichier `kencoder.entitlements` a été créé mais **DOIT être ajouté manuellement au projet Xcode** pour fonctionner correctement.

### 📋 Étape 1 : Ouvrir le projet
```bash
cd /Users/ken/Code/swiftui-projects/kencoder
open kencoder.xcodeproj
```

### 📋 Étape 2 : Ajouter le fichier entitlements au projet

1. **Dans le navigateur de fichiers (panneau gauche)** :
   - Faites un clic droit sur le dossier `kencoder` (dossier bleu avec l'icône)
   - Sélectionnez "Add Files to 'kencoder'..."

2. **Dans le dialogue de sélection** :
   - Naviguez vers : `/Users/ken/Code/swiftui-projects/kencoder/kencoder/`
   - Sélectionnez le fichier : `kencoder.entitlements`
   - **IMPORTANT** : Cochez "Copy items if needed"
   - **IMPORTANT** : Cochez la target "kencoder"
   - Cliquez sur "Add"

### 📋 Étape 3 : Vérifier la configuration du target

1. **Cliquez sur le projet "kencoder"** (en haut du navigateur de fichiers, icône bleue)

2. **Sélectionnez le target "kencoder"** dans la liste

3. **Allez dans l'onglet "Signing & Capabilities"**

4. **Vérifiez que ces capabilities sont activées** :
   - ✅ **App Sandbox** (doit être activé)
   - ✅ **File Access** → User Selected Files → **Read/Write**
   - ✅ **Network** → Outgoing Connections (Client)
   - ✅ **Network** → Incoming Connections (Server)

5. **Allez dans l'onglet "Build Settings"**

6. **Cherchez "Code Signing Entitlements"** (utilisez le champ de recherche)

7. **Vérifiez que la valeur est** : `kencoder/kencoder.entitlements`
   - Si ce n'est pas le cas, double-cliquez et entrez : `kencoder/kencoder.entitlements`

### 📋 Étape 4 : Configurer l'icône de l'application

1. **Dans le navigateur de fichiers** :
   - Ouvrez : `kencoder/Assets.xcassets`
   - Cliquez sur : `AppIcon`

2. **Vérifiez que l'image `kencoder-logo.png` est bien présente** dans toutes les tailles

3. **Si l'icône n'est pas visible** :
   - Glissez-déposez l'image `/Users/ken/Code/swiftui-projects/kencoder/kencoder/Assets.xcassets/AppIcon.appiconset/kencoder-logo.png`
   - Sur **toutes** les tailles d'icônes (16x16, 32x32, 128x128, 256x256, 512x512)
   - Xcode devrait automatiquement redimensionner l'image

### 📋 Étape 5 : Clean Build et Rebuild

1. **Menu Product** → **Clean Build Folder** (ou `⌘⇧K`)

2. **Menu Product** → **Build** (ou `⌘B`)

3. **Vérifiez qu'il n'y a pas d'erreurs de compilation**

### 📋 Étape 6 : Lancer l'application

1. **Menu Product** → **Run** (ou `⌘R`)

2. **Testez les fonctionnalités** :
   - ✅ `⌘N` → Créer un nouveau fichier
   - ✅ `⌘O` → Ouvrir un fichier (le dialogue doit s'afficher)
   - ✅ `⌘S` → Sauvegarder (le dialogue doit s'afficher)
   - ✅ `⌘,` → Ouvrir les préférences
   - ✅ L'icône doit être visible dans le Dock

### 🔍 Vérifications

#### Vérifier que le fichier entitlements est bien lié :
1. Sélectionnez `kencoder.entitlements` dans le navigateur
2. Ouvrez l'inspecteur de fichiers (panneau de droite, icône 📄)
3. Sous "Target Membership", vérifiez que "kencoder" est coché ✅

#### Vérifier les entitlements dans le terminal :
```bash
cd /Users/ken/Code/swiftui-projects/kencoder
cat kencoder/kencoder.entitlements
```

Devrait afficher :
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>com.apple.security.app-sandbox</key>
	<true/>
	<key>com.apple.security.files.user-selected.read-write</key>
	<true/>
	<key>com.apple.security.network.client</key>
	<true/>
	<key>com.apple.security.network.server</key>
	<true/>
</dict>
</plist>
```

### 🐛 Si le problème persiste

#### Si les dialogues de fichiers ne s'ouvrent toujours pas :

1. **Vérifiez dans Xcode** :
   - Target → Signing & Capabilities
   - **Supprimez** la capability "App Sandbox"
   - **Ré-ajoutez** "App Sandbox" via le bouton "+ Capability"
   - Cochez à nouveau "User Selected Files" → "Read/Write"

2. **Vérifiez les logs** :
   - Ouvrez Console.app
   - Filtrez par "kencoder"
   - Cherchez les erreurs "entitlements" ou "sandbox"

#### Si l'icône ne s'affiche toujours pas :

1. **Dans le terminal** :
   ```bash
   killall Dock
   ```

2. **Redémarrez l'application** depuis Xcode

3. **Vérifiez que le fichier PNG existe** :
   ```bash
   ls -la /Users/ken/Code/swiftui-projects/kencoder/kencoder/Assets.xcassets/AppIcon.appiconset/kencoder-logo.png
   ```

### 📞 Support

Si après toutes ces étapes les problèmes persistent :

1. **Exportez les logs de build** :
   - Menu Product → Clean Build Folder
   - Menu Product → Build
   - Si erreurs, copiez-les complètement

2. **Vérifiez la version de Xcode** :
   ```bash
   xcodebuild -version
   ```
   Requis : Xcode 15.0 ou supérieur

3. **Vérifiez macOS** :
   ```bash
   sw_vers
   ```
   Requis : macOS 13.0 (Ventura) ou supérieur

---

## 🎯 Checklist Finale

Avant de considérer que tout fonctionne :

- [ ] Le fichier `kencoder.entitlements` est visible dans Xcode
- [ ] Le fichier `kencoder.entitlements` est coché dans "Target Membership"
- [ ] "Code Signing Entitlements" = `kencoder/kencoder.entitlements`
- [ ] "App Sandbox" est activé dans Signing & Capabilities
- [ ] "User Selected Files" est coché en "Read/Write"
- [ ] Le projet compile sans erreurs (`⌘B`)
- [ ] L'application démarre (`⌘R`)
- [ ] `⌘O` ouvre un dialogue de sélection de fichiers
- [ ] `⌘S` ouvre un dialogue de sauvegarde de fichiers
- [ ] L'icône KenCoder est visible dans le Dock
- [ ] Aucune erreur "entitlements" dans la console

---

**Si toutes ces étapes sont complétées, KenCoder devrait fonctionner parfaitement ! 🚀**

*Document créé le 17 octobre 2025*  
*KenCoder v0.1 - Configuration Xcode*

