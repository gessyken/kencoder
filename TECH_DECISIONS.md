# Décisions Techniques - KenCoder

Ce document capture les choix techniques majeurs effectués durant le développement de KenCoder, avec leur justification et leurs trade-offs.

## Architecture

### MVVM (Model-View-ViewModel)

**Décision** : Utiliser l'architecture MVVM pour structurer l'application.

**Justification** :
- ✅ Séparation claire des responsabilités
- ✅ Testabilité accrue (ViewModels testables unitairement)
- ✅ Pattern recommandé pour SwiftUI
- ✅ Facilite la maintenance et l'évolution du code

**Trade-offs** :
- ⚠️ Légère complexité additionnelle pour petites features
- ⚠️ Nécessite discipline pour éviter "massive ViewModels"

**Alternatives considérées** :
- **MVC** : Trop simpliste, coupling fort
- **VIPER** : Over-engineering pour ce projet
- **TCA (The Composable Architecture)** : Trop opinionated, courbe d'apprentissage élevée

---

## UI Framework

### SwiftUI + AppKit (Hybride)

**Décision** : SwiftUI comme framework principal, avec AppKit via NSViewRepresentable pour composants avancés.

**Justification** :
- ✅ SwiftUI moderne, déclaratif, moins de code
- ✅ AppKit pour NSTextView (éditeur avancé avec line numbers, undo/redo)
- ✅ Meilleure intégration macOS avec AppKit pour certains composants
- ✅ Future-proof (SwiftUI direction d'Apple)

**Trade-offs** :
- ⚠️ Complexité du bridging SwiftUI ↔ AppKit
- ⚠️ Certaines limitations SwiftUI (résolu par AppKit)
- ⚠️ Besoin de comprendre les deux frameworks

**Alternatives considérées** :
- **AppKit pur** : Plus de code, moins moderne, moins déclaratif
- **SwiftUI pur** : Limité pour éditeur de code avancé (TextEditor trop simple)

---

## Éditeur de Texte

### NSTextView (AppKit) via NSViewRepresentable

**Décision** : Wrapper NSTextView dans SwiftUI pour l'éditeur principal.

**Justification** :
- ✅ NSTextView mature et puissant
- ✅ Support natif line numbers (NSTextContainer)
- ✅ Undo/Redo automatique (NSUndoManager)
- ✅ Performance excellente pour gros fichiers
- ✅ Accès complet aux attributs (coloration syntaxique)

**Trade-offs** :
- ⚠️ Code bridge SwiftUI ↔ AppKit nécessaire
- ⚠️ Courbe d'apprentissage AppKit
- ⚠️ Gestion manuelle de certains aspects (scroll sync)

**Alternatives considérées** :
- **SwiftUI TextEditor** :
  - ❌ Trop limité (pas de line numbers natifs)
  - ❌ Pas d'accès aux attributs pour coloration
  - ❌ Undo/Redo basique
- **Custom Text Engine (TextKit 2)** :
  - ❌ Trop complexe à implémenter from scratch
  - ❌ Temps de développement prohibitif pour MVP
  - ✅ Envisageable pour v2.0+ si besoin avancé

---

## Coloration Syntaxique

### Regex-based Highlighter (NSTextStorage)

**Décision** : Système de coloration basé sur regex appliqué à NSTextStorage.

**Justification** :
- ✅ Rapide à implémenter pour MVP
- ✅ Flexible (règles JSON configurables)
- ✅ Performance acceptable pour fichiers moyens (<5000 lignes)
- ✅ Pas de dépendances externes

**Trade-offs** :
- ⚠️ Performance limitée pour très gros fichiers
- ⚠️ Pas de coloration contextuelle avancée (ex: scopes imbriqués)
- ⚠️ Maintenance des regex complexe

**Alternatives considérées** :
- **TextKit 2 + TreeSitter** :
  - ✅ Performance excellente
  - ✅ Coloration contextuelle précise
  - ❌ Complexité d'intégration élevée
  - ❌ Temps de développement important
  - 📝 **Recommandé pour v2.0** après MVP
- **highlight.js via WKWebView** :
  - ❌ Perte fonctionnalité native (undo/redo, sélection)
  - ❌ Performance rendering inférieure
  - ✅ Utile uniquement pour preview HTML

**Optimisations prévues** :
- Debouncing (300ms) pour éviter recoloration à chaque frappe
- Coloration incrémentale (seulement lignes modifiées)
- Thread background pour gros fichiers
- Cache des patterns regex compilés

---

## Gestion des Thèmes

### JSON Theme Files

**Décision** : Thèmes définis en JSON dans `Resources/Themes/`.

**Justification** :
- ✅ Format lisible et modifiable
- ✅ Pas de recompilation pour ajouter thème
- ✅ Facilite contribution communauté
- ✅ Portable (peut être importé/exporté)

**Trade-offs** :
- ⚠️ Parsing JSON runtime (négligeable)
- ⚠️ Validation manuelle des thèmes

**Alternatives considérées** :
- **Thèmes en code (Swift)** : Moins flexible, nécessite recompilation
- **Plist** : Moins lisible que JSON
- **YAML** : Nécessite dépendance externe

---

## Gestion de Fichiers

### NSOpenPanel / NSSavePanel (AppKit)

**Décision** : Utiliser les dialogues natifs AppKit pour ouverture/sauvegarde.

**Justification** :
- ✅ UI native macOS (cohérence UX)
- ✅ Accès sandboxed sécurisé
- ✅ Gestion automatique des permissions
- ✅ Support Drag & Drop

**Trade-offs** :
- ⚠️ API AppKit (pas SwiftUI FileImporter/FileExporter)

**Alternatives considérées** :
- **SwiftUI FileImporter/FileExporter** :
  - ⚠️ Moins flexible
  - ⚠️ Limité pour multi-sélection
  - ✅ Plus SwiftUI-natif
  - 📝 Envisager migration future si améliorations Apple

---

## Architecture de Projet

### Target macOS 13+ (Ventura)

**Décision** : Support macOS 13.0 minimum.

**Justification** :
- ✅ Balance adoption utilisateurs vs features modernes
- ✅ SwiftUI stable et mature depuis macOS 13
- ✅ API modernes disponibles (TextKit, SwiftUI avancé)
- ✅ ~85% des Mac peuvent upgrader vers Ventura+

**Trade-offs** :
- ⚠️ Exclusion Mac <2017 (anciens modèles)
- ⚠️ Certaines features macOS 14+ non utilisables

**Alternatives considérées** :
- **macOS 14+ (Sonoma)** : Trop récent, adoption insuffisante
- **macOS 12+ (Monterey)** : Limiterait accès à certaines API modernes

---

## Polices

### JetBrains Mono

**Décision** : Police par défaut pour l'éditeur.

**Justification** :
- ✅ Monospace, optimisée pour code
- ✅ Ligatures optionnelles
- ✅ Excellent readability
- ✅ Open source (OFL license)
- ✅ Large adoption développeurs

**Trade-offs** :
- ⚠️ Taille du bundle (+1.5 MB pour 3 fonts)

**Alternatives considérées** :
- **SF Mono** : Apple, mais non distribuable légalement
- **Menlo/Monaco** : Moins modernes visuellement
- **Fira Code** : Excellente aussi, choix arbitraire

---

## Tests

### XCTest (Natif)

**Décision** : Tests unitaires avec XCTest framework natif.

**Justification** :
- ✅ Intégré Xcode (pas de dépendance)
- ✅ Support CI/CD natif
- ✅ Documentation abondante

**Trade-offs** :
- ⚠️ Syntaxe moins moderne que Quick/Nimble

**Alternatives considérées** :
- **Quick/Nimble** : Syntaxe BDD élégante, mais dépendance externe
- **Swift Testing (nouveau)** : Trop récent (iOS 18+/macOS 15+)

---

## Gestion de Dépendances

### Aucune dépendance externe (MVP)

**Décision** : Éviter dépendances Swift Package Manager pour MVP.

**Justification** :
- ✅ Simplicité setup
- ✅ Pas de conflits versions
- ✅ Build rapide
- ✅ Contrôle total du code

**Trade-offs** :
- ⚠️ Réinventer certaines roues (ThemeManager, etc.)

**Futures dépendances envisagées** :
- **TreeSitter** (v2.0) : Coloration syntaxique avancée
- **LanguageServerProtocol** (v2.0) : LSP client
- **SwiftSyntax** : Analyse Swift si support ajouté

---

## Persistance

### UserDefaults + AppStorage

**Décision** : UserDefaults pour préférences, AppStorage pour state SwiftUI.

**Justification** :
- ✅ Simple et natif
- ✅ Suffisant pour préférences app
- ✅ Binding automatique avec AppStorage

**Trade-offs** :
- ⚠️ Limité aux types simples
- ⚠️ Non adapté pour gros volumes données

**Alternatives considérées** :
- **Core Data** : Over-engineering pour préférences
- **JSON Files** : Moins intégré, gestion manuelle
- **CloudKit** : Futur (v2.0) pour sync cloud

---

## Multi-onglets

### Custom TabView SwiftUI

**Décision** : Implémenter système d'onglets custom (pas TabView standard).

**Justification** :
- ✅ Contrôle total UI (style VS Code)
- ✅ Gestion ordre onglets (drag & drop)
- ✅ Close buttons sur tabs
- ✅ État par onglet (dirty indicator)

**Trade-offs** :
- ⚠️ Plus de code vs TabView natif
- ⚠️ Gestion manuelle state

**Alternatives considérées** :
- **TabView SwiftUI natif** : Limité visuellement, pas assez flexible
- **NSTabView** : AppKit, moins moderne

---

## Preview HTML

### WKWebView

**Décision** : WKWebView pour preview HTML live.

**Justification** :
- ✅ Moteur Safari (rendu fidèle)
- ✅ JavaScript support
- ✅ Inspect Element debug possible
- ✅ Auto-reload via JS injection

**Trade-offs** :
- ⚠️ Overhead memory pour gros DOM

**Alternatives considérées** :
- **Safari externe** : Mauvaise UX
- **Rendu custom** : Impossiblement complexe

---

## Terminal Intégré

### Process + PTY (Optionnel v1.0)

**Décision** : Terminal basique via Process wrapper (optionnel).

**Justification** :
- ✅ Simple pour MVP
- ✅ Pas de dépendance lourde

**Trade-offs** :
- ⚠️ Fonctionnalités limitées vs vrai terminal
- ⚠️ Pas de ANSI colors (MVP)

**Alternatives considérées** :
- **iTerm2 embed** : Licensing complexe
- **Terminal.app shortcut** : Fallback acceptable

---

## Documentation

### Markdown (README, CONTRIBUTING, CHANGELOG)

**Décision** : Documentation en Markdown dans repo.

**Justification** :
- ✅ Standard open source
- ✅ Lisible sur GitHub
- ✅ Versionné avec code
- ✅ Facile à maintenir

---

## CI/CD

### GitHub Actions (Futur)

**Décision** : CI/CD avec GitHub Actions (pas dans MVP).

**Justification** :
- ✅ Gratuit pour projets publics
- ✅ Intégration GitHub native
- ✅ Support macOS runners

**Futures pipelines** :
- Build + Tests automatiques
- SwiftLint
- Code coverage
- Release automation

---

## Décisions en Suspens

### À décider dans futures versions

1. **LSP Integration** (v2.0)
   - TreeSitter vs autre parser
   - Quel protocol LSP client library ?

2. **Extensions System** (v2.0+)
   - JavaScript plugins ?
   - Swift plugins compilés ?
   - Sandbox sécurisé ?

3. **Cloud Sync** (v2.0+)
   - CloudKit vs backend custom ?
   - E2E encryption ?

4. **Multi-curseurs** (v1.5)
   - Implémentation custom NSTextView ?

---

## Révisions

| Date | Décision | Auteur | Raison |
|------|----------|--------|--------|
| 2025-10-17 | Document initial | Cursor AI | Capture décisions MVP v0.1 |

---

**Note** : Ce document est vivant et sera mis à jour au fur et à mesure du développement.

