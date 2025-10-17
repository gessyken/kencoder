//
//  kencoderApp.swift
//  kencoder
//
//  Created by Aurel KENNE on 17/10/2025.
//

import SwiftUI

/// Point d'entrée principal de l'application KenCoder
@main
struct kencoderApp: App {
    @StateObject private var appViewModel = AppViewModel()
    @State private var showPreferences = false
    
    init() {
        // Charger les polices personnalisées au démarrage
        FontLoader.loadCustomFonts()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 800, minHeight: 600)
                .environmentObject(appViewModel)
        }
        .windowStyle(.hiddenTitleBar)
        
        // Fenêtre séparée pour les préférences
        Settings {
            PreferencesView()
                .frame(minWidth: 650, minHeight: 550)
        }
        .commands {
            // Commandes de fichier
            CommandGroup(replacing: .newItem) {
                Button("Nouveau fichier") {
                    appViewModel.createNewFile()
                }
                .keyboardShortcut("n", modifiers: .command)
                
                Button("Ouvrir...") {
                    appViewModel.openFile()
                }
                .keyboardShortcut("o", modifiers: .command)
                
                Divider()
                
                Button("Ouvrir un dossier...") {
                    appViewModel.openFolder()
                }
                .keyboardShortcut("o", modifiers: [.command, .shift])
            }
            
            // Commandes de sauvegarde
            CommandGroup(after: .saveItem) {
                Button("Enregistrer") {
                    appViewModel.saveActiveDocument()
                }
                .keyboardShortcut("s", modifiers: .command)
                .disabled(appViewModel.activeDocument == nil)
                
                Button("Enregistrer sous...") {
                    appViewModel.saveActiveDocumentAs()
                }
                .keyboardShortcut("s", modifiers: [.command, .shift])
                .disabled(appViewModel.activeDocument == nil)
            }
            
            // Les préférences sont maintenant gérées automatiquement par Settings {}
        }
    }
}
