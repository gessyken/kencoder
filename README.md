# KenCoder

**Un éditeur de code macOS natif, beau, rapide et optimisé**

<p align="center">
  <img src="https://img.shields.io/badge/macOS-13%2B-blue" />
  <img src="https://img.shields.io/badge/Swift-5.0-orange" />
  <img src="https://img.shields.io/badge/License-MIT-green" />
</p>

## 📖 Description

KenCoder est un éditeur de code moderne conçu spécifiquement pour macOS, optimisé pour le développement web (HTML, CSS, JavaScript, PHP). Il combine une interface élégante avec des fonctionnalités puissantes pour offrir une expérience de codage fluide et agréable.

## ✨ Fonctionnalités

### Version 0.1 - MVP (En cours de développement)

- ✅ **Éditeur de code avancé**
  - Coloration syntaxique en temps réel (HTML, CSS, JS, PHP)
  - Numéros de ligne
  - Police monospace (JetBrains Mono)
  - Undo/Redo complet
  
- ✅ **Gestion de fichiers**
  - Ouverture et sauvegarde de fichiers
  - Support multi-formats (.html, .css, .js, .php)
  - Détection automatique des modifications non sauvegardées
  
- ✅ **Interface moderne**
  - Thème sombre élégant (#0B0E14)
  - Interface SwiftUI native
  - Animations fluides
  
- ✅ **Fonctionnalités avancées**
  - Multi-onglets
  - Sidebar projet avec arborescence de fichiers
  - Recherche et remplacement (avec support regex)
  - Split view (vertical/horizontal)
  - Command Palette (⌘⇧P)
  - Preview HTML live
  
- ✅ **Productivité**
  - Raccourcis clavier intuitifs
  - Auto-sauvegarde
  - Restauration de session
  - Préférences personnalisables

## 🚀 Installation

### Prérequis

- macOS 13.0 (Ventura) ou ultérieur
- Xcode 14.0+

### Build depuis les sources

```bash
# Cloner le repository
git clone https://github.com/votre-username/kencoder.git
cd kencoder

# Ouvrir dans Xcode
open kencoder.xcodeproj

# Ou builder en ligne de commande
xcodebuild -scheme kencoder -configuration Debug
```

### Installation

1. Builder le projet dans Xcode (⌘B)
2. L'application se trouve dans `Products/kencoder.app`
3. Glisser-déposer dans `/Applications`

## 📚 Utilisation

### Raccourcis clavier

| Raccourci | Action |
|-----------|--------|
| ⌘N | Nouveau fichier |
| ⌘O | Ouvrir un fichier |
| ⌘S | Sauvegarder |
| ⌘⇧S | Sauvegarder sous... |
| ⌘W | Fermer l'onglet |
| ⌘F | Rechercher |
| ⌘⇧F | Rechercher et remplacer |
| ⌘⇧P | Command Palette |
| ⌘P | Ouvrir rapidement |
| ⌘, | Préférences |

### Premiers pas

1. **Ouvrir un fichier** : ⌘O ou glisser-déposer un fichier sur l'icône
2. **Ouvrir un projet** : File > Open Folder pour charger un dossier entier
3. **Éditer** : La coloration syntaxique s'active automatiquement selon l'extension
4. **Preview** : Pour les fichiers HTML, activer le panel de preview en temps réel

## 🏗️ Architecture

Le projet suit l'architecture **MVVM (Model-View-ViewModel)** :

```
kencoder/
├── kencoderApp.swift           # Point d'entrée
├── Sources/
│   ├── Views/                  # Vues SwiftUI
│   │   ├── WelcomeView.swift
│   │   ├── EditorView.swift
│   │   └── ...
│   ├── ViewModels/             # Logique de présentation
│   ├── Models/                 # Modèles de données
│   ├── Services/               # Services métier
│   │   ├── FileService.swift
│   │   └── SyntaxHighlighter.swift
│   └── Utilities/              # Utilitaires
├── Resources/
│   ├── Fonts/                  # JetBrains Mono
│   └── Themes/                 # Thèmes de coloration
└── Tests/                      # Tests unitaires
```

## 🧪 Tests

```bash
# Lancer les tests unitaires
xcodebuild test -scheme kencoder

# Ou via Xcode
⌘U
```

## 🎨 Personnalisation

### Thèmes

Les thèmes sont définis dans `Resources/Themes/` au format JSON. Vous pouvez créer vos propres thèmes en suivant le format :

```json
{
  "name": "Mon Thème",
  "background": "#0B0E14",
  "foreground": "#B3B1AD",
  "keyword": "#FF8F40",
  "string": "#AAD94C",
  "comment": "#626A73"
}
```

### Polices

Pour changer la police de l'éditeur :
1. Ouvrir Préférences (⌘,)
2. Onglet "Apparence"
3. Sélectionner la police et la taille

## 🗺️ Roadmap

### Version 0.2 (Futur)

- [ ] Support LSP (Language Server Protocol)
- [ ] Autocomplétion intelligente
- [ ] Snippets de code
- [ ] Extensions/Plugins
- [ ] Synchronisation cloud
- [ ] Support multi-langages étendu
- [ ] Débogueur intégré
- [ ] Terminal intégré avancé

## 🤝 Contribution

Les contributions sont les bienvenues ! Consultez [CONTRIBUTING.md](CONTRIBUTING.md) pour les guidelines.

### Développement

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📝 Changelog

Voir [CHANGELOG.md](CHANGELOG.md) pour l'historique des versions.

## 📄 Licence

Ce projet est sous licence MIT. Voir [LICENSE](LICENSE) pour plus de détails.

## 👤 Auteur

**Aurel KENNE**

- GitHub: [@votre-username](https://github.com/votre-username)

## 🙏 Remerciements

- Police [JetBrains Mono](https://www.jetbrains.com/lp/mono/)
- Icônes [SF Symbols](https://developer.apple.com/sf-symbols/)
- Inspiration : Visual Studio Code, Sublime Text, TextMate

---

**Note** : Ce projet est actuellement en développement actif (MVP v0.1). Les fonctionnalités sont ajoutées progressivement selon la roadmap définie.

