# Guide Utilisateur - KenCoder v0.1

## 📖 Table des Matières

1. [Introduction](#introduction)
2. [Premiers Pas](#premiers-pas)
3. [Interface](#interface)
4. [Fonctionnalités](#fonctionnalités)
5. [Raccourcis Clavier](#raccourcis-clavier)
6. [Préférences](#préférences)
7. [Astuces & FAQ](#astuces--faq)

---

## 🎯 Introduction

Bienvenue dans **KenCoder**, votre éditeur de code macOS natif optimisé pour le développement web.

KenCoder est conçu pour offrir une expérience d'édition fluide avec :

- ✨ Coloration syntaxique en temps réel
- 📁 Gestion de projets multi-fichiers
- 🎨 Interface sombre élégante
- ⚡️ Performance optimisée
- 🔍 Recherche et remplacement puissants

---

## 🚀 Premiers Pas

### Installation

1. **Télécharger** KenCoder.app
2. **Glisser-déposer** dans `/Applications`
3. **Lancer** l'application (⌘ + Espace, taper "KenCoder")

### Première utilisation

Au lancement, vous verrez l'écran d'accueil avec trois options :

1. **Nouveau fichier** (⌘N) - Créer un fichier vide
2. **Ouvrir un fichier** (⌘O) - Ouvrir un fichier existant
3. **Ouvrir un dossier** (⌘⇧O) - Ouvrir un projet complet

---

## 🖥️ Interface

### Zones principales

```
┌──────────────────────────────────────────┐
│  Onglets (fichiers ouverts)             │
├────────┬─────────────────────────────────┤
│        │  Éditeur de code                │
│ Side   │  - Line numbers à gauche        │
│ bar    │  - Coloration syntaxique        │
│        │  - Curseur position             │
├────────┴─────────────────────────────────┤
│  Status bar (ligne, col, langage)       │
└──────────────────────────────────────────┘
```

### Sidebar (barre latérale)

La sidebar affiche l'arborescence du projet :

- 📁 Dossiers (clic pour expand/collapse)
- 📄 Fichiers (clic pour ouvrir)
- 🔍 Hiérarchie complète du projet

### Onglets

Les onglets permettent de travailler sur plusieurs fichiers :

- Nom du fichier + icône selon le type
- `•` indique un fichier modifié non sauvegardé
- `×` pour fermer l'onglet

### Status Bar

En bas de l'écran :

- **Nom du fichier** - Fichier actif
- **Langage** - Type détecté (HTML, CSS, JS, PHP...)
- **Ligne, Col** - Position du curseur
- **Total lignes** - Nombre de lignes
- **UTF-8** - Encodage

---

## ⚙️ Fonctionnalités

### 1. Gestion de Fichiers

#### Ouvrir

- **⌘O** : Ouvrir un fichier
- **⌘⇧O** : Ouvrir un dossier (projet)
- **Glisser-déposer** : Déposer un fichier sur l'icône

#### Sauvegarder

- **⌘S** : Sauvegarder
- **⌘⇧S** : Sauvegarder sous...
- L'indicateur `•` disparaît après sauvegarde

#### Fermer

- **⌘W** : Fermer l'onglet actif
- Confirmation si fichier modifié

### 2. Édition de Texte

#### Opérations de base

- **⌘C** / **⌘V** / **⌘X** : Copier/Coller/Couper
- **⌘Z** : Annuler
- **⌘⇧Z** : Rétablir
- **⌘A** : Tout sélectionner

#### Sélection

- **Double-clic** : Sélectionner un mot
- **Triple-clic** : Sélectionner une ligne
- **Shift + flèches** : Étendre la sélection

### 3. Recherche et Remplacement

**Ouvrir** : ⌘F

#### Options

- 🔤 **Respecter la casse** : Recherche sensible à la casse
- ⭐️ **Regex** : Utiliser expressions régulières
- ⬆️⬇️ **Navigation** : Occurrence précédente/suivante

#### Remplacer

1. Cliquer sur `▼` pour afficher "Remplacer par"
2. Entrer le texte de remplacement
3. **Remplacer** : Remplacer occurrence actuelle
4. **Tout remplacer** : Remplacer toutes les occurrences

### 4. Command Palette

**Ouvrir** : ⌘⇧P

La Command Palette donne accès rapide à toutes les commandes :

- Taper pour filtrer
- ↑↓ pour naviguer
- ⏎ pour exécuter

Commandes disponibles :

- Nouveau fichier
- Ouvrir fichier/dossier
- Sauvegarder
- Fermer onglet
- Basculer sidebar
- Changer thème
- Préférences

### 5. Coloration Syntaxique

KenCoder colore automatiquement selon le type de fichier :

**HTML**

- Tags : `<div>`, `</div>`
- Attributs : `class=""`, `id=""`
- Commentaires : `<!-- -->`

**CSS**

- Sélecteurs : `.class`, `#id`, `body`
- Propriétés : `color:`, `font-size:`
- Valeurs : couleurs, unités, nombres

**JavaScript**

- Keywords : `const`, `let`, `function`, `if`, `return`
- Strings : `"..."`, `'...'`, `` `...` ``
- Functions : `myFunction()`
- Comments : `//` et `/* */`

**PHP**

- Tags : `<?php`, `?>`
- Variables : `$var`
- Keywords : `echo`, `if`, `foreach`
- Functions : `myFunc()`

### 6. Preview HTML (Aperçu)

Pour les fichiers HTML, un aperçu en temps réel est disponible :

1. Ouvrir un fichier `.html`
2. Le preview s'affiche dans un panel
3. **Actualiser** 🔄 : Recharger le preview
4. **Safari** 🧭 : Ouvrir dans le navigateur

#### Serveur Local

Pour tester avec des ressources externes :

1. Cliquer sur "Démarrer serveur"
2. Le serveur démarre sur `http://localhost:8000`
3. Accéder depuis le navigateur
4. Arrêter avec "Arrêter serveur"

### 7. Intégration Git

Si votre projet est un repository Git :

- 📊 **Statut** : Fichiers modifiés affichés dans sidebar
- ✅ **Commit** : Créer des commits depuis l'app
- 🌿 **Branches** : Voir la branche actuelle

---

## ⌨️ Raccourcis Clavier

### Fichiers

| Raccourci | Action              |
| --------- | ------------------- |
| ⌘N        | Nouveau fichier     |
| ⌘O        | Ouvrir fichier      |
| ⌘⇧O       | Ouvrir dossier      |
| ⌘S        | Sauvegarder         |
| ⌘⇧S       | Sauvegarder sous... |
| ⌘W        | Fermer onglet       |

### Édition

| Raccourci | Action            |
| --------- | ----------------- |
| ⌘C        | Copier            |
| ⌘V        | Coller            |
| ⌘X        | Couper            |
| ⌘Z        | Annuler           |
| ⌘⇧Z       | Rétablir          |
| ⌘A        | Tout sélectionner |
| ⌘F        | Rechercher        |

### Navigation

| Raccourci | Action            |
| --------- | ----------------- |
| ⌘⇧P       | Command Palette   |
| ⌘P        | Ouvrir rapidement |
| ⌘B        | Basculer sidebar  |
| ⌘,        | Préférences       |

---

## ⚙️ Préférences

**Ouvrir** : ⌘,

### Éditeur

**Taille de police** : 10-24 pt (défaut : 14pt)

- Ajuster la lisibilité selon votre écran

**Taille de tabulation** : 2, 4 ou 8 espaces

- Standard : 4 espaces

**Utiliser des espaces** : ON/OFF

- Remplacer tabulations par espaces

**Numéros de ligne** : ON/OFF

- Afficher/masquer les line numbers

**Retour à la ligne** : ON/OFF

- Word wrap automatique

**Sauvegarde auto** : ON/OFF

- Sauvegarder automatiquement après modifications

### Apparence

**Thème** : Sombre / Clair

- Thème sombre : fond #0B0E14
- Thème clair : fond #FAFAFA
- ⚠️ Redémarrage requis

### Avancé

**Réinitialiser l'application**

- Efface toutes les préférences
- Supprime la session sauvegardée
- ⚠️ Action irréversible

---

## 💡 Astuces & FAQ

### Astuces

**1. Restauration de session**
KenCoder sauvegarde automatiquement vos fichiers ouverts. Au prochain lancement, votre session sera restaurée.

**2. Multi-sélection**
Utilisez ⌘ + clic pour sélectionner plusieurs fichiers dans la sidebar.

**3. Recherche rapide**
⌘F puis tapez immédiatement - pas besoin de cliquer dans le champ.

**4. Performance**
Pour les fichiers très volumineux (>5000 lignes), désactivez temporairement la coloration syntaxique dans les préférences.

**5. Shortcuts personnalisés**
Les raccourcis standards macOS fonctionnent (⌘←, ⌘→, ⌥←, ⌥→).

### FAQ

**Q: KenCoder supporte quels langages ?**
A: Version 0.1 : HTML, CSS, JavaScript, PHP, JSON, XML, Markdown, Plain Text

**Q: Puis-je utiliser mes propres thèmes ?**
A: Dans cette version, seuls les thèmes inclus sont disponibles. Support thèmes custom en v0.2+

**Q: La coloration syntaxique est lente, pourquoi ?**
A: La coloration utilise un debounce de 300ms. Pour de très gros fichiers, c'est normal.

**Q: Mes fichiers sont-ils sauvegardés automatiquement ?**
A: Seulement si vous activez "Sauvegarde auto" dans les préférences.

**Q: Comment ouvrir un fichier dans un éditeur externe ?**
A: Clic droit sur le fichier dans la sidebar > "Révéler dans Finder"

**Q: KenCoder fonctionne hors ligne ?**
A: Oui ! Aucune connexion internet requise.

**Q: Quelle version de macOS minimum ?**
A: macOS 13.0 (Ventura) ou ultérieur

**Q: Le terminal intégré sera disponible ?**
A: Oui, prévu pour la version 0.2

---

## 🆘 Support

**Problèmes** : Ouvrir une issue sur GitHub

**Email** : support@kencoder.dev (fictif)

**Documentation** : README.md dans le projet

---

## 🎉 Merci d'utiliser KenCoder !

Version 0.1.0 MVP - Octobre 2025
