//
//  CommandPaletteView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Command Palette (⌘⇧P) - Palette de commandes rapides
struct CommandPaletteView: View {
    @Binding var isPresented: Bool
    @ObservedObject var viewModel: AppViewModel
    
    @State private var searchText: String = ""
    @State private var selectedIndex: Int = 0
    
    private var filteredCommands: [Command] {
        let allCommands = Command.allCommands
        
        if searchText.isEmpty {
            return allCommands
        }
        
        return allCommands.filter { command in
            command.title.localizedCaseInsensitiveContains(searchText) ||
            command.description.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        ZStack {
            // Background overlay
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture {
                    isPresented = false
                }
            
            // Palette
            VStack(spacing: 0) {
                // Barre de recherche
                HStack(spacing: 12) {
                    Image(systemName: "command")
                        .font(.system(size: 18))
                        .foregroundColor(KenCoderTheme.accent)
                    
                    TextField("Tapez une commande...", text: $searchText)
                        .textFieldStyle(.plain)
                        .font(.system(size: 14))
                        .foregroundColor(KenCoderTheme.foreground)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(KenCoderTheme.editor)
                
                Divider()
                    .background(Color(hex: "253340"))
                
                // Liste des commandes
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(Array(filteredCommands.enumerated()), id: \.element.id) { index, command in
                            CommandRow(
                                command: command,
                                isSelected: index == selectedIndex
                            )
                            .contentShape(Rectangle())
                            .onTapGesture {
                                executeCommand(command)
                            }
                        }
                    }
                }
                .frame(maxHeight: 400)
            }
            .frame(width: 600)
            .background(KenCoderTheme.gutter)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.5), radius: 20, x: 0, y: 10)
        }
        .onAppear {
            selectedIndex = 0
        }
    }
    
    /// Exécute une commande
    private func executeCommand(_ command: Command) {
        isPresented = false
        
        // Exécuter l'action de la commande
        switch command.action {
        case .newFile:
            viewModel.createNewFile()
        case .openFile:
            viewModel.openFile()
        case .openFolder:
            viewModel.openFolder()
        case .save:
            viewModel.saveActiveDocument()
        case .saveAs:
            viewModel.saveActiveDocumentAs()
        case .closeTab:
            if let doc = viewModel.activeDocument {
                viewModel.closeDocument(doc)
            }
        case .toggleSidebar:
            // À implémenter
            break
        case .toggleTheme:
            // À implémenter
            break
        case .preferences:
            // À implémenter
            break
        }
    }
}

/// Ligne de commande
struct CommandRow: View {
    let command: Command
    let isSelected: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            // Icône
            Image(systemName: command.icon)
                .font(.system(size: 16))
                .foregroundColor(isSelected ? KenCoderTheme.accent : KenCoderTheme.lineNumber)
                .frame(width: 24)
            
            // Titre et description
            VStack(alignment: .leading, spacing: 2) {
                Text(command.title)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(isSelected ? .white : KenCoderTheme.foreground)
                
                Text(command.description)
                    .font(.system(size: 11))
                    .foregroundColor(KenCoderTheme.lineNumber)
            }
            
            Spacer()
            
            // Raccourci
            if let shortcut = command.shortcut {
                Text(shortcut)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(KenCoderTheme.lineNumber)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 4)
                            .fill(KenCoderTheme.editor)
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(isSelected ? KenCoderTheme.editor : Color.clear)
        )
        .padding(.horizontal, 8)
        .padding(.vertical, 2)
    }
}

// MARK: - Command Model

/// Modèle de commande
struct Command: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let icon: String
    let shortcut: String?
    let action: CommandAction
    
    enum CommandAction {
        case newFile
        case openFile
        case openFolder
        case save
        case saveAs
        case closeTab
        case toggleSidebar
        case toggleTheme
        case preferences
    }
    
    static let allCommands: [Command] = [
        Command(
            title: "Nouveau fichier",
            description: "Créer un nouveau fichier vide",
            icon: "doc.badge.plus",
            shortcut: "⌘N",
            action: .newFile
        ),
        Command(
            title: "Ouvrir un fichier",
            description: "Ouvrir un fichier existant",
            icon: "doc.text",
            shortcut: "⌘O",
            action: .openFile
        ),
        Command(
            title: "Ouvrir un dossier",
            description: "Ouvrir un dossier projet",
            icon: "folder",
            shortcut: "⌘⇧O",
            action: .openFolder
        ),
        Command(
            title: "Enregistrer",
            description: "Enregistrer le fichier actif",
            icon: "square.and.arrow.down",
            shortcut: "⌘S",
            action: .save
        ),
        Command(
            title: "Enregistrer sous...",
            description: "Enregistrer sous un nouveau nom",
            icon: "square.and.arrow.down.on.square",
            shortcut: "⌘⇧S",
            action: .saveAs
        ),
        Command(
            title: "Fermer l'onglet",
            description: "Fermer l'onglet actif",
            icon: "xmark.circle",
            shortcut: "⌘W",
            action: .closeTab
        ),
        Command(
            title: "Basculer la sidebar",
            description: "Afficher/masquer la sidebar",
            icon: "sidebar.left",
            shortcut: "⌘B",
            action: .toggleSidebar
        ),
        Command(
            title: "Changer de thème",
            description: "Basculer entre thème clair et sombre",
            icon: "circle.lefthalf.filled",
            shortcut: nil,
            action: .toggleTheme
        ),
        Command(
            title: "Préférences",
            description: "Ouvrir les préférences",
            icon: "gearshape",
            shortcut: "⌘,",
            action: .preferences
        )
    ]
}

#Preview {
    CommandPaletteView(
        isPresented: .constant(true),
        viewModel: AppViewModel()
    )
}

