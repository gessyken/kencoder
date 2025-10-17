# Guide de contribution à KenCoder

Merci de votre intérêt pour contribuer à KenCoder ! Ce document fournit les guidelines pour contribuer au projet.

## 📋 Table des matières

- [Code de conduite](#code-de-conduite)
- [Comment contribuer](#comment-contribuer)
- [Standards de code](#standards-de-code)
- [Architecture du projet](#architecture-du-projet)
- [Tests](#tests)
- [Pull Requests](#pull-requests)

## Code de conduite

En participant à ce projet, vous acceptez de maintenir un environnement respectueux et inclusif pour tous.

## Comment contribuer

### Signaler un bug

1. Vérifiez que le bug n'a pas déjà été signalé dans les [Issues](https://github.com/votre-username/kencoder/issues)
2. Si non, créez une nouvelle issue avec :
   - Un titre descriptif
   - Une description détaillée du problème
   - Les étapes pour reproduire le bug
   - La version de macOS et de l'app
   - Des captures d'écran si pertinent

### Proposer une fonctionnalité

1. Vérifiez la [Roadmap](README.md#roadmap) pour voir si la fonctionnalité est déjà prévue
2. Créez une issue avec le tag `enhancement`
3. Décrivez clairement :
   - Le besoin/problème que cela résout
   - La solution proposée
   - Des alternatives considérées

### Contribuer du code

1. **Fork** le repository
2. **Créez une branche** depuis `main` :
   ```bash
   git checkout -b feature/ma-fonctionnalite
   ```
3. **Développez** votre fonctionnalité
4. **Testez** votre code
5. **Commitez** vos changements avec des messages clairs :
   ```bash
   git commit -m "feat: ajoute la fonctionnalité X"
   ```
6. **Push** vers votre fork
7. **Créez une Pull Request**

## Standards de code

### Style Swift

- Suivre les [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)
- Indentation : **4 espaces** (pas de tabs)
- Longueur de ligne : **120 caractères max**
- Nommer les variables en **camelCase**, les types en **PascalCase**

### Conventions de nommage

```swift
// ✅ Bon
struct EditorView: View { }
class FileService: ObservableObject { }
var currentFile: URL?
func saveFile() { }

// ❌ Mauvais
struct editor_view: View { }
class fileservice: ObservableObject { }
var CurrentFile: URL?
func Save_File() { }
```

### Commentaires

- Utiliser `///` pour la documentation des types et méthodes publiques
- Utiliser `//` pour les commentaires inline
- Expliquer le **pourquoi**, pas le **quoi** (le code doit être auto-explicatif)

```swift
/// Service gérant les opérations de fichiers (lecture, écriture, sauvegarde)
class FileService: ObservableObject {
    
    /// Ouvre un fichier avec NSOpenPanel
    /// - Returns: URL du fichier sélectionné, ou nil si annulé
    func openFile() -> URL? {
        // Afficher le dialogue de sélection
        let panel = NSOpenPanel()
        // ...
    }
}
```

### Organisation des fichiers

```
kencoder/
├── Sources/
│   ├── Views/           # Vues SwiftUI
│   ├── ViewModels/      # ViewModels (logique de présentation)
│   ├── Models/          # Modèles de données
│   ├── Services/        # Services métier
│   └── Utilities/       # Extensions et helpers
├── Resources/
│   ├── Fonts/
│   └── Themes/
└── Tests/
```

## Architecture du projet

### MVVM

KenCoder utilise l'architecture **MVVM** (Model-View-ViewModel) :

- **Model** : Structures de données pures
- **View** : Vues SwiftUI (UI uniquement)
- **ViewModel** : Logique de présentation et état

### Exemple

```swift
// Model
struct Document {
    var url: URL
    var content: String
}

// ViewModel
class EditorViewModel: ObservableObject {
    @Published var document: Document?
    private let fileService: FileService
    
    func openFile() {
        // Logique métier
    }
}

// View
struct EditorView: View {
    @StateObject var viewModel = EditorViewModel()
    
    var body: some View {
        // UI uniquement
    }
}
```

### Services

Les services sont des classes réutilisables pour la logique métier :

- `FileService` : Gestion des fichiers
- `SyntaxHighlighter` : Coloration syntaxique
- `ThemeManager` : Gestion des thèmes
- etc.

## Tests

### Tests unitaires

- Écrire des tests pour toute nouvelle fonctionnalité
- Tests placés dans `Tests/`
- Utiliser XCTest

```swift
import XCTest
@testable import kencoder

class FileServiceTests: XCTestCase {
    var fileService: FileService!
    
    override func setUp() {
        super.setUp()
        fileService = FileService()
    }
    
    func testReadFile() throws {
        // Test implementation
    }
}
```

### Lancer les tests

```bash
# Ligne de commande
xcodebuild test -scheme kencoder

# Xcode
⌘U
```

## Pull Requests

### Checklist avant PR

- [ ] Le code compile sans warnings
- [ ] Les tests passent (`⌘U`)
- [ ] Le code respecte les standards
- [ ] Les commentaires sont à jour
- [ ] README mis à jour si nécessaire
- [ ] Pas de fichiers générés/temporaires committés

### Format du titre de PR

Utiliser [Conventional Commits](https://www.conventionalcommits.org/) :

- `feat: ` nouvelle fonctionnalité
- `fix: ` correction de bug
- `docs: ` documentation
- `style: ` formatage, style
- `refactor: ` refactoring
- `test: ` ajout/modification de tests
- `chore: ` maintenance

**Exemples :**
- `feat: ajoute la coloration syntaxique pour Python`
- `fix: corrige le crash lors de l'ouverture de gros fichiers`
- `docs: met à jour le README avec les shortcuts`

### Description de PR

Inclure :
1. **Qu'est-ce qui change ?** Description claire
2. **Pourquoi ?** Contexte et motivation
3. **Comment ?** Approche technique si pertinent
4. **Screenshots/GIF** si changement UI
5. **Tests** décrire comment tester

### Review process

1. Au moins 1 review approuvée requise
2. Tous les commentaires doivent être résolus
3. Les tests CI doivent passer
4. Pas de conflits avec `main`

## Questions ?

N'hésitez pas à :
- Ouvrir une issue pour discuter
- Contacter les mainteneurs

Merci pour votre contribution ! 🎉

