# 🚨 URGENCE - ACTIONS IMMÉDIATES REQUISES

## ⚠️ POURQUOI LES PROBLÈMES NE SONT PAS ENCORE RÉSOLUS

Les modifications de code ont été faites **MAIS** certaines étapes **DOIVENT ÊTRE FAITES MANUELLEMENT DANS XCODE**.

---

## 🎯 SUIVEZ CES ÉTAPES DANS L'ORDRE

### 1️⃣ OUVRIR LE PROJET

```bash
cd /Users/ken/Code/swiftui-projects/kencoder
open kencoder.xcodeproj
```

**Attendez que Xcode s'ouvre complètement.**

---

### 2️⃣ AJOUTER LE FICHIER ENTITLEMENTS AU PROJET

#### C'EST L'ÉTAPE LA PLUS IMPORTANTE ! ⚠️

1. Dans le **panneau gauche de Xcode** (Project Navigator)
2. Faites un **clic droit** sur le dossier bleu `kencoder`
3. Sélectionnez **"Add Files to 'kencoder'..."**
4. Dans le dialogue :
   - Naviguez vers : `/Users/ken/Code/swiftui-projects/kencoder/kencoder/`
   - Sélectionnez : `kencoder.entitlements`
   - **COCHEZ** "Copy items if needed"
   - **COCHEZ** la target "kencoder"
   - Cliquez **"Add"**

**Vérification** : Le fichier `kencoder.entitlements` doit maintenant apparaître dans la liste des fichiers du projet.

---

### 3️⃣ VÉRIFIER LES SIGNING & CAPABILITIES

1. Cliquez sur **"kencoder"** (icône bleue en haut du Project Navigator)
2. Sélectionnez le **target "kencoder"** (sous TARGETS, pas PROJECTS)
3. Allez dans l'onglet **"Signing & Capabilities"**

**Vérifiez que ces capabilities sont présentes** :

#### ✅ App Sandbox
- Doit être activé (si absent, ajoutez-le via "+ Capability")

#### ✅ File Access → User Selected Files
- **IMPORTANT** : Sélectionnez **"Read/Write"** (pas "Read Only")
- C'est ce qui permet d'ouvrir et sauvegarder des fichiers

#### ✅ Network
- **Outgoing Connections (Client)** : coché
- **Incoming Connections (Server)** : coché
- C'est ce qui permet le serveur HTTP local

---

### 4️⃣ VÉRIFIER CODE SIGNING ENTITLEMENTS

1. Toujours dans le **target "kencoder"**
2. Allez dans l'onglet **"Build Settings"**
3. Cherchez : **"Code Signing Entitlements"**
   - Utilisez le champ de recherche en haut à droite
4. **Vérifiez que la valeur est** : `kencoder/kencoder.entitlements`
   - Si c'est vide, double-cliquez et tapez : `kencoder/kencoder.entitlements`

---

### 5️⃣ CLEAN BUILD FOLDER

**Menu Product** → **Clean Build Folder**

Ou appuyez sur `⌘⇧K`

**Attendez que le nettoyage se termine.**

---

### 6️⃣ REBUILD LE PROJET

**Menu Product** → **Build**

Ou appuyez sur `⌘B`

**Vérifiez qu'il n'y a AUCUNE erreur de compilation.**

Si des erreurs apparaissent, **COPIEZ-LES TOUTES** et envoyez-les moi.

---

### 7️⃣ LANCER L'APPLICATION

**Menu Product** → **Run**

Ou appuyez sur `⌘R`

---

### 8️⃣ TESTER LES FONCTIONNALITÉS

Une fois l'application lancée :

#### Test 1 : Ouvrir un fichier
- Appuyez sur `⌘O`
- **UN DIALOGUE DE SÉLECTION DOIT S'OUVRIR**
- Si ça fonctionne → ✅ Entitlements OK

#### Test 2 : Sauvegarder un fichier
- Créez un nouveau fichier : `⌘N`
- Tapez du texte
- Appuyez sur `⌘S`
- **UN DIALOGUE DE SAUVEGARDE DOIT S'OUVRIR**
- Si ça fonctionne → ✅ Sauvegarde OK

#### Test 3 : Raccourcis clavier
- `⌘N` → Nouveau fichier doit se créer
- `⌘,` → Préférences doivent s'ouvrir
- Si ça fonctionne → ✅ Raccourcis OK

#### Test 4 : Icône
- **Regardez dans le Dock**
- L'icône KenCoder doit être visible
- Si l'icône n'apparaît pas, exécutez dans le terminal :
  ```bash
  killall Dock
  ```

---

## 🐛 SI ÇA NE FONCTIONNE TOUJOURS PAS

### Pour l'erreur "Unable to display save panel" :

1. Retournez dans **Signing & Capabilities**
2. **Supprimez** complètement "App Sandbox" (clic sur la croix)
3. **Ré-ajoutez** "App Sandbox" via "+ Capability"
4. Recochez **"User Selected Files"** → **"Read/Write"**
5. Faites un **Clean Build** (`⌘⇧K`)
6. Faites un **Build** (`⌘B`)
7. Lancez (`⌘R`)

### Pour l'icône :

1. Dans Xcode, ouvrez **Assets.xcassets**
2. Cliquez sur **AppIcon**
3. **Glissez-déposez** l'image `kencoder-logo.png` sur **toutes les tailles** :
   - 16x16
   - 32x32
   - 128x128
   - 256x256
   - 512x512
4. Clean Build (`⌘⇧K`) et Rebuild (`⌘B`)
5. Dans le terminal : `killall Dock`

---

## 📊 CHECKLIST FINALE

Avant de me dire que ça ne fonctionne pas, vérifiez :

- [ ] J'ai ouvert le projet dans Xcode
- [ ] J'ai ajouté `kencoder.entitlements` au projet via "Add Files to..."
- [ ] Le fichier `kencoder.entitlements` apparaît dans le Project Navigator
- [ ] Dans "Target Membership" (panneau droit), "kencoder" est coché
- [ ] Dans "Signing & Capabilities", "App Sandbox" est activé
- [ ] Dans "Signing & Capabilities", "User Selected Files" est en "Read/Write"
- [ ] Dans "Build Settings", "Code Signing Entitlements" = `kencoder/kencoder.entitlements`
- [ ] J'ai fait Clean Build Folder (`⌘⇧K`)
- [ ] J'ai fait Build (`⌘B`) et il n'y a pas d'erreurs
- [ ] J'ai lancé l'app (`⌘R`)
- [ ] J'ai testé `⌘O` et le dialogue s'ouvre
- [ ] J'ai testé `⌘S` et le dialogue s'ouvre
- [ ] J'ai vérifié l'icône dans le Dock

---

## 🆘 ENVOYEZ-MOI CES INFOS SI ÇA NE MARCHE PAS

Si après TOUTES ces étapes ça ne fonctionne toujours pas :

### 1. Capture d'écran de Signing & Capabilities
Dans Xcode, prenez une capture d'écran de l'onglet "Signing & Capabilities" du target kencoder.

### 2. Erreurs de compilation
Si le build échoue, copiez **TOUTES** les erreurs.

### 3. Logs de la console
Ouvrez Console.app, filtrez par "kencoder", et copiez les erreurs qui apparaissent quand vous essayez d'ouvrir un fichier.

### 4. Version de Xcode
```bash
xcodebuild -version
```

### 5. Version de macOS
```bash
sw_vers
```

---

## ⚡ RÉSUMÉ EN 3 ÉTAPES

Si vous ne voulez lire que l'essentiel :

1. **Ouvrir Xcode** : `open kencoder.xcodeproj`
2. **Ajouter le fichier entitlements** : Clic droit sur dossier kencoder → Add Files → Sélectionner `kencoder.entitlements`
3. **Clean + Rebuild** : `⌘⇧K` puis `⌘B` puis `⌘R`

**APRÈS ÇA, TOUT DEVRAIT FONCTIONNER.** ✅

---

*Document créé le 17 octobre 2025*  
*KenCoder v0.1 - Actions Urgentes*

