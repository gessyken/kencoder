//
//  WelcomeView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Vue d'accueil de KenCoder
/// Affiche un écran de bienvenue élégant avec actions rapides
struct WelcomeView: View {
    @ObservedObject var viewModel: AppViewModel
    
    @State private var isHoveringNewFile = false
    @State private var isHoveringOpenFile = false
    @State private var isHoveringOpenFolder = false
    
    var body: some View {
        ZStack {
            // Fond dégradé élégant
            LinearGradient(
                colors: [
                    Color(hex: "0B0E14"),
                    Color(hex: "1C2433")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Logo et titre
                VStack(spacing: 16) {
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .font(.system(size: 80, weight: .light))
                        .foregroundColor(Color(hex: "59C2FF"))
                        .shadow(color: Color(hex: "59C2FF").opacity(0.3), radius: 20)
                    
                    Text("KenCoder")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Éditeur de code macOS natif")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(Color(hex: "B3B1AD"))
                }
                .padding(.bottom, 30)
                
                // Actions rapides
                VStack(spacing: 16) {
                    // Nouveau fichier
                    WelcomeButton(
                        icon: "doc.badge.plus",
                        title: "Nouveau fichier",
                        subtitle: "Créer un nouveau document",
                        shortcut: "⌘N",
                        isHovering: $isHoveringNewFile
                    ) {
                        viewModel.createNewFile()
                    }
                    
                    // Ouvrir un fichier
                    WelcomeButton(
                        icon: "doc.text",
                        title: "Ouvrir un fichier",
                        subtitle: "Ouvrir un fichier existant",
                        shortcut: "⌘O",
                        isHovering: $isHoveringOpenFile
                    ) {
                        viewModel.openFile()
                    }
                    
                    // Ouvrir un dossier
                    WelcomeButton(
                        icon: "folder",
                        title: "Ouvrir un dossier",
                        subtitle: "Ouvrir un projet complet",
                        shortcut: "⌘⇧O",
                        isHovering: $isHoveringOpenFolder
                    ) {
                        viewModel.openFolder()
                    }
                }
                .padding(.horizontal, 40)
                .frame(maxWidth: 500)
                
                Spacer()
                
                // Version et copyright
                VStack(spacing: 8) {
                    Text("Version 0.1.0 MVP")
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "626A73"))
                    
                    Text("© 2025 Aurel KENNE. Tous droits réservés.")
                        .font(.system(size: 11))
                        .foregroundColor(Color(hex: "626A73"))
                }
                .padding(.bottom, 20)
            }
        }
        .frame(minWidth: 800, minHeight: 600)
    }
}

/// Bouton d'action de la vue d'accueil
struct WelcomeButton: View {
    let icon: String
    let title: String
    let subtitle: String
    let shortcut: String
    @Binding var isHovering: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Icône
                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundColor(Color(hex: "59C2FF"))
                    .frame(width: 50)
                
                // Textes
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text(subtitle)
                        .font(.system(size: 13))
                        .foregroundColor(Color(hex: "B3B1AD"))
                }
                
                Spacer()
                
                // Raccourci
                Text(shortcut)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(Color(hex: "626A73"))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color(hex: "1C2433"))
                    )
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(hex: "0F1622"))
                    .shadow(
                        color: isHovering ? Color(hex: "59C2FF").opacity(0.2) : .clear,
                        radius: 10
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isHovering ? Color(hex: "59C2FF").opacity(0.5) : Color(hex: "253340"),
                        lineWidth: 1
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.2)) {
                isHovering = hovering
            }
        }
    }
}

#Preview {
    WelcomeView(viewModel: AppViewModel())
}

