//
//  FindReplaceView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Vue de recherche et remplacement (Find/Replace)
struct FindReplaceView: View {
    @Binding var isPresented: Bool
    @Binding var searchText: String
    @Binding var replaceText: String
    @Binding var isRegex: Bool
    @Binding var isCaseSensitive: Bool
    
    var onFind: () -> Void
    var onFindNext: () -> Void
    var onFindPrevious: () -> Void
    var onReplace: () -> Void
    var onReplaceAll: () -> Void
    
    @State private var showReplace: Bool = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Ligne de recherche
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(KenCoderTheme.lineNumber)
                    .font(.system(size: 14))
                
                TextField("Rechercher", text: $searchText)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))
                    .foregroundColor(KenCoderTheme.foreground)
                    .onSubmit {
                        onFindNext()
                    }
                
                // Options
                HStack(spacing: 4) {
                    ToggleButton(
                        icon: "textformat",
                        isActive: $isCaseSensitive,
                        tooltip: "Respecter la casse"
                    )
                    
                    ToggleButton(
                        icon: "asterisk.circle",
                        isActive: $isRegex,
                        tooltip: "Utiliser regex"
                    )
                }
                
                // Navigation
                HStack(spacing: 4) {
                    Button(action: onFindPrevious) {
                        Image(systemName: "chevron.up")
                            .font(.system(size: 12))
                    }
                    .buttonStyle(PlainButtonStyle())
                    .help("Précédent")
                    
                    Button(action: onFindNext) {
                        Image(systemName: "chevron.down")
                            .font(.system(size: 12))
                    }
                    .buttonStyle(PlainButtonStyle())
                    .help("Suivant")
                }
                .foregroundColor(KenCoderTheme.foreground)
                
                // Toggle Replace
                Button(action: { showReplace.toggle() }) {
                    Image(systemName: showReplace ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12))
                }
                .buttonStyle(PlainButtonStyle())
                .foregroundColor(KenCoderTheme.foreground)
                .help("Afficher remplacer")
                
                // Close
                Button(action: { isPresented = false }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 12))
                }
                .buttonStyle(PlainButtonStyle())
                .foregroundColor(KenCoderTheme.lineNumber)
                .help("Fermer")
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            
            // Ligne de remplacement (conditionnelle)
            if showReplace {
                Divider()
                    .background(Color(hex: "253340"))
                
                HStack(spacing: 8) {
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .foregroundColor(KenCoderTheme.lineNumber)
                        .font(.system(size: 14))
                    
                    TextField("Remplacer par", text: $replaceText)
                        .textFieldStyle(.plain)
                        .font(.system(size: 13))
                        .foregroundColor(KenCoderTheme.foreground)
                        .onSubmit {
                            onReplace()
                        }
                    
                    // Boutons de remplacement
                    HStack(spacing: 8) {
                        Button("Remplacer") {
                            onReplace()
                        }
                        .buttonStyle(PlainButtonStyle())
                        .font(.system(size: 12))
                        .foregroundColor(KenCoderTheme.accent)
                        
                        Button("Tout remplacer") {
                            onReplaceAll()
                        }
                        .buttonStyle(PlainButtonStyle())
                        .font(.system(size: 12))
                        .foregroundColor(KenCoderTheme.accent)
                    }
                    .padding(.trailing, 36) // Aligner avec la ligne du haut
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
        }
        .background(KenCoderTheme.gutter)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundColor(Color(hex: "253340")),
            alignment: .bottom
        )
    }
}

/// Bouton toggle pour les options
struct ToggleButton: View {
    let icon: String
    @Binding var isActive: Bool
    let tooltip: String
    
    var body: some View {
        Button(action: { isActive.toggle() }) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(isActive ? KenCoderTheme.accent : KenCoderTheme.lineNumber)
                .frame(width: 20, height: 20)
                .background(
                    RoundedRectangle(cornerRadius: 4)
                        .fill(isActive ? KenCoderTheme.accent.opacity(0.2) : Color.clear)
                )
        }
        .buttonStyle(PlainButtonStyle())
        .help(tooltip)
    }
}

#Preview {
    FindReplaceView(
        isPresented: .constant(true),
        searchText: .constant("test"),
        replaceText: .constant("example"),
        isRegex: .constant(false),
        isCaseSensitive: .constant(true),
        onFind: {},
        onFindNext: {},
        onFindPrevious: {},
        onReplace: {},
        onReplaceAll: {}
    )
    .frame(width: 600)
}

