# Checklist QA - KenCoder v0.1 MVP

## 📋 Tests Fonctionnels

### ✅ Étape 1 : Initialisation
- [x] L'application démarre sans crash
- [x] L'écran d'accueil s'affiche correctement
- [x] Le logo KenCoder est visible
- [x] La police JetBrains Mono est chargée
- [x] Le thème sombre est appliqué par défaut

### ✅ Étape 2 : Gestion de Fichiers

#### Ouverture de fichiers
- [ ] ⌘O ouvre le dialogue de sélection
- [ ] Les fichiers supportés sont filtrés (HTML, CSS, JS, PHP, TXT)
- [ ] Le contenu du fichier s'affiche dans l'éditeur
- [ ] Les accents et caractères UTF-8 sont préservés
- [ ] Ouvrir plusieurs fichiers crée plusieurs onglets

#### Sauvegarde de fichiers
- [ ] ⌘S sauvegarde le fichier actif
- [ ] ⌘⇧S ouvre "Enregistrer sous"
- [ ] L'indicateur "dirty" (•) apparaît après modification
- [ ] L'indicateur disparaît après sauvegarde
- [ ] La sauvegarde écrase correctement le fichier

#### Gestion d'erreurs
- [ ] Message d'erreur si fichier introuvable
- [ ] Message d'erreur si permission refusée
- [ ] Gestion correcte des fichiers avec encodage non-UTF8

### ✅ Étape 3 : Éditeur de Texte

#### Édition de base
- [ ] Saisie de texte fluide
- [ ] Copier/Coller fonctionne (⌘C/⌘V)
- [ ] Undo/Redo fonctionnent (⌘Z/⌘⇧Z)
- [ ] Sélection de texte à la souris
- [ ] Double-clic sélectionne un mot

#### Line numbers
- [ ] Numéros de ligne affichés à gauche
- [ ] Numéros synchronisés avec le scroll
- [ ] Ligne actuelle mise en évidence
- [ ] Les numéros s'ajustent avec l'ajout/suppression de lignes

#### Status bar
- [ ] Nom du fichier affiché
- [ ] Type de langage détecté correctement
- [ ] Position ligne/colonne affichée
- [ ] Nombre total de lignes affiché
- [ ] Encodage UTF-8 affiché

#### Performance
- [ ] Pas de lag pour fichiers < 1000 lignes
- [ ] Performance acceptable pour fichiers 1000-5000 lignes
- [ ] Ouverture fichier 10000+ lignes testée

### ✅ Étape 4 : Multi-onglets & Sidebar

#### Onglets
- [ ] Plusieurs fichiers ouverts simultanément
- [ ] Clic sur onglet change de fichier actif
- [ ] Bouton fermer (×) sur chaque onglet
- [ ] Alerte de confirmation si fichier modifié
- [ ] Indicateur dirty (•) sur l'onglet
- [ ] Icône selon type de fichier

#### Sidebar projet
- [ ] "Ouvrir un dossier" affiche l'arborescence
- [ ] Clic sur fichier l'ouvre dans un onglet
- [ ] Les dossiers sont expandables/collapsibles
- [ ] Fichiers triés (dossiers puis fichiers alphabétiques)
- [ ] Fermer le projet vide la sidebar

#### Persistance de session
- [ ] Relancer l'app restaure les onglets ouverts
- [ ] Le fichier actif est restauré
- [ ] Le dossier projet est restauré
- [ ] Fichiers supprimés ne causent pas de crash

### ✅ Étape 5 : Coloration Syntaxique

#### HTML
- [ ] Tags colorés (`<div>`, `</div>`)
- [ ] Attributs colorés (`class=`, `id=`)
- [ ] Commentaires HTML colorés (`<!-- -->`)
- [ ] DOCTYPE coloré

#### CSS
- [ ] Sélecteurs colorés
- [ ] Propriétés colorées (`color:`, `font-size:`)
- [ ] Valeurs colorées (couleurs hex, unités)
- [ ] At-rules colorées (`@media`, `@import`)

#### JavaScript
- [ ] Keywords colorés (`const`, `let`, `function`)
- [ ] Strings colorés (`"..."`, `'...'`, `` `...` ``)
- [ ] Functions colorées
- [ ] Numbers colorés
- [ ] Commentaires colorés (`//`, `/* */`)

#### PHP
- [ ] Tags PHP colorés (`<?php`, `?>`)
- [ ] Variables colorées (`$var`)
- [ ] Keywords colorés
- [ ] Functions colorées

#### Performance
- [ ] Coloration appliquée avec debounce (300ms)
- [ ] Pas de lag pendant la frappe
- [ ] Performance OK pour fichiers moyens (< 2000 lignes)

### ✅ Étape 6 : Fonctionnalités UX

#### Find/Replace
- [ ] ⌘F ouvre le panel de recherche
- [ ] Recherche simple trouve les occurrences
- [ ] Navigation suivant/précédent fonctionne
- [ ] Option "respecter la casse" fonctionne
- [ ] Option "regex" fonctionne
- [ ] Remplacer une occurrence
- [ ] Remplacer toutes les occurrences

#### Command Palette
- [ ] ⌘⇧P ouvre la palette
- [ ] Recherche filtre les commandes
- [ ] Clic sur commande l'exécute
- [ ] ESC ferme la palette

#### Préférences
- [ ] ⌘, ouvre les préférences
- [ ] Changer taille de police s'applique
- [ ] Changer taille de tabulation s'applique
- [ ] Toggle line numbers fonctionne
- [ ] Auto-save toggle fonctionne
- [ ] Changement de thème nécessite redémarrage
- [ ] Réinitialiser efface les préférences

#### Shortcuts clavier
- [ ] ⌘N nouveau fichier
- [ ] ⌘O ouvrir fichier
- [ ] ⌘⇧O ouvrir dossier
- [ ] ⌘S sauvegarder
- [ ] ⌘⇧S sauvegarder sous
- [ ] ⌘W fermer onglet
- [ ] ⌘, préférences

### ✅ Étape 7 : Preview HTML

#### Preview panel
- [ ] Preview affiche le HTML rendu
- [ ] Mise à jour après sauvegarde
- [ ] Bouton refresh actualise l'aperçu
- [ ] CSS inline est appliqué
- [ ] JavaScript fonctionne (si présent)
- [ ] Liens relatifs résolus correctement

#### Serveur local
- [ ] Bouton démarre serveur sur port 8000
- [ ] URL http://localhost:8000 accessible
- [ ] Fichiers du dossier accessibles
- [ ] Bouton arrête le serveur

### ✅ Étape 8 : Git (Optionnel)

#### Git status
- [ ] Détection automatique si dossier est un repo Git
- [ ] Affichage des fichiers modifiés dans sidebar
- [ ] Icônes selon statut (M, A, D, ??)

#### Git operations
- [ ] Init repository fonctionne
- [ ] Add files fonctionne
- [ ] Commit avec message fonctionne
- [ ] Affichage de la branche actuelle

## 🐛 Tests de Bugs Connus

### Bugs critiques
- [ ] Aucun crash lors de l'utilisation normale
- [ ] Pas de perte de données non sauvegardées
- [ ] Gestion correcte des permissions fichiers

### Bugs mineurs
- [ ] (À documenter pendant les tests)

## 🎨 Tests d'UI/UX

### Apparence
- [ ] Thème sombre cohérent partout
- [ ] Polices lisibles (taille 14pt par défaut)
- [ ] Icônes SF Symbols claires
- [ ] Padding et spacing cohérents

### Animations
- [ ] Transitions fluides entre vues
- [ ] Hover effects sur boutons
- [ ] Animations de spring sur onglets

### Responsive
- [ ] Redimensionnement de fenêtre fonctionne
- [ ] Sidebar redimensionnable
- [ ] UI s'adapte à différentes tailles

## 🔧 Tests Techniques

### Memory leaks
- [ ] Pas de memory leaks détectés (Instruments)
- [ ] Fermeture d'onglets libère la mémoire

### Performance
- [ ] Temps de démarrage < 2s
- [ ] Ouverture fichier < 500ms
- [ ] Coloration syntaxique < 1s pour fichier moyen

### Compatibilité
- [ ] Fonctionne sur macOS 13.0 (Ventura)
- [ ] Fonctionne sur macOS 14.0 (Sonoma)
- [ ] Fonctionne sur macOS 15.0 (Sequoia)

## ✅ Critères d'Acceptation Finaux

- [ ] Tous les tests fonctionnels passent
- [ ] Aucun bug critique
- [ ] Documentation complète (README)
- [ ] Tests unitaires passent
- [ ] Build .app fonctionne
- [ ] Code propre et commenté

---

**Date des tests** : _______________

**Testeur** : _______________

**Version** : v0.1.0 MVP

**Notes** :

