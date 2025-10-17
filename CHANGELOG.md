# Changelog

Toutes les modifications notables de ce projet seront documentées dans ce fichier.

Le format est basé sur [Keep a Changelog](https://keepachangelog.com/fr/1.0.0/),
et ce projet adhère à [Semantic Versioning](https://semver.org/lang/fr/).

## [Non publié]

### En cours

- Architecture MVVM complète
- FileService pour gestion de fichiers
- Éditeur de code avec NSTextView
- Système d'onglets multi-fichiers
- Coloration syntaxique (HTML, CSS, JS, PHP)

## [0.1.0] - 2025-10-17

### Ajouté

- ✨ Initialisation du projet KenCoder
- ✨ Structure de dossiers MVVM (Sources/, Resources/, Tests/)
- ✨ Écran d'accueil élégant avec thème sombre
- ✨ Intégration de la police JetBrains Mono
- ✨ Thèmes JSON (dark & light)
- ✨ Configuration macOS 13+ (Ventura)
- ✨ Raccourcis clavier de base (⌘N, ⌘O, ⌘⇧O)
- ✨ README complet avec documentation
- ✨ CONTRIBUTING.md avec guidelines de contribution
- ✨ Support des types de fichiers : HTML, CSS, JS, PHP, TXT

### Structure

```
kencoder/
├── kencoderApp.swift           # Point d'entrée
├── ContentView.swift            # Vue principale
├── Sources/
│   ├── Views/
│   │   └── WelcomeView.swift   # Écran d'accueil
│   ├── ViewModels/              # (À venir)
│   ├── Models/                  # (À venir)
│   ├── Services/                # (À venir)
│   └── Utilities/               # (À venir)
├── Resources/
│   ├── Fonts/
│   │   ├── JetBrainsMono-Regular.ttf
│   │   ├── JetBrainsMono-Bold.ttf
│   │   └── JetBrainsMono-Italic.ttf
│   └── Themes/
│       ├── dark-theme.json
│       └── light-theme.json
└── Tests/                       # (À venir)
```

### Configuration

- **macOS Target** : 13.0 (Ventura) minimum
- **Swift Version** : 5.0
- **Architecture** : MVVM
- **UI Framework** : SwiftUI + AppKit (hybride)

### Design

- **Thème par défaut** : Dark (#0B0E14)
- **Police éditeur** : JetBrains Mono 14pt
- **Style** : Moderne, épuré, animations fluides
- **Icônes** : SF Symbols

---

## Notes de version

### À venir dans 0.2.0

- [ ] FileService complet (open/save/save-as)
- [ ] Éditeur de code fonctionnel avec line numbers
- [ ] Undo/Redo
- [ ] Multi-onglets
- [ ] Sidebar projet
- [ ] Coloration syntaxique temps réel

### Roadmap future

- **v0.3** : Recherche/Remplacement, Split view
- **v0.4** : Command Palette, Préférences
- **v0.5** : Preview HTML live
- **v1.0** : Version stable complète
- **v2.0** : LSP, Extensions, Cloud sync

---

**Légende :**
- ✨ Nouveau
- 🐛 Correction de bug
- 🔧 Maintenance
- 📝 Documentation
- 🚀 Performance
- ♻️ Refactoring
- 🎨 UI/UX
- 🔒 Sécurité

---

*Ce changelog est maintenu à jour à chaque version. Pour plus de détails, consultez les [commits](https://github.com/votre-username/kencoder/commits/main) et [releases](https://github.com/votre-username/kencoder/releases).*

