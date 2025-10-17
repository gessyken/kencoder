//
//  MainEditorView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Vue principale de l'éditeur intégrant sidebar, onglets et éditeur
struct MainEditorView: View {
    @ObservedObject var viewModel: AppViewModel
    @State private var sidebarWidth: CGFloat = 250
    @State private var isSidebarVisible: Bool = true
    
    var body: some View {
        HStack(spacing: 0) {
            // Sidebar (si visible et si projet ouvert ou documents ouverts)
            if isSidebarVisible {
                SidebarView(viewModel: viewModel)
                    .frame(width: sidebarWidth)
                
                Divider()
                    .background(Color(hex: "253340"))
            }
            
            // Zone principale (onglets + éditeur)
            VStack(spacing: 0) {
                // Barre d'onglets
                if !viewModel.openDocuments.isEmpty {
                    TabBarView(viewModel: viewModel)
                    
                    Divider()
                        .background(Color(hex: "253340"))
                }
                
                // Éditeur ou message vide
                if let activeDocument = viewModel.activeDocument,
                   let index = viewModel.openDocuments.firstIndex(where: { $0.id == activeDocument.id }) {
                    EditorView(
                        viewModel: viewModel,
                        document: Binding(
                            get: { viewModel.openDocuments[index] },
                            set: { viewModel.openDocuments[index] = $0 }
                        )
                    )
                } else if viewModel.openDocuments.isEmpty {
                    // Message "Aucun fichier ouvert"
                    emptyStateView
                }
            }
        }
        .background(KenCoderTheme.editor)
    }
    
    /// Vue affichée quand aucun fichier n'est ouvert
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "doc.text.magnifyingglass")
                .font(.system(size: 64))
                .foregroundColor(KenCoderTheme.lineNumber)
            
            Text("Aucun éditeur ouvert")
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(KenCoderTheme.foreground)
            
            Text("Ouvrez un fichier pour commencer à coder")
                .font(.system(size: 14))
                .foregroundColor(KenCoderTheme.lineNumber)
            
            HStack(spacing: 16) {
                Button(action: {
                    viewModel.createNewFile()
                }) {
                    Label("Nouveau fichier", systemImage: "doc.badge.plus")
                        .font(.system(size: 13))
                }
                .buttonStyle(.borderedProminent)
                .tint(KenCoderTheme.accent)
                
                Button(action: {
                    viewModel.openFile()
                }) {
                    Label("Ouvrir un fichier", systemImage: "doc.text")
                        .font(.system(size: 13))
                }
                .buttonStyle(.bordered)
            }
            .padding(.top, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(KenCoderTheme.editor)
    }
}

#Preview {
    MainEditorView(viewModel: {
        let vm = AppViewModel()
        vm.showEditor = true
        return vm
    }())
}

