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
                .sheet(isPresented: $showPreferences) {
                    PreferencesView()
                }
        }
        .windowStyle(.hiddenTitleBar)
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
            
            // Commande Préférences
            CommandGroup(replacing: .appSettings) {
                Button("Préférences...") {
                    showPreferences = true
                }
                .keyboardShortcut(",", modifiers: .command)
            }
        }
    }
}
