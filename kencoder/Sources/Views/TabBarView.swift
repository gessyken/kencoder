//
//  TabBarView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Barre d'onglets pour gérer plusieurs fichiers ouverts
struct TabBarView: View {
    @ObservedObject var viewModel: AppViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 0) {
                ForEach(viewModel.openDocuments) { document in
                    TabButton(
                        document: document,
                        isActive: viewModel.activeDocument?.id == document.id,
                        onSelect: {
                            viewModel.activeDocument = document
                        },
                        onClose: {
                            closeDocumentWithConfirmation(document)
                        }
                    )
                }
            }
        }
        .frame(height: 36)
        .background(KenCoderTheme.gutter)
    }
    
    /// Ferme un document avec confirmation si modifié
    private func closeDocumentWithConfirmation(_ document: FileDocument) {
        if document.isDirty {
            // Afficher une alerte de confirmation
            let alert = NSAlert()
            alert.messageText = "Voulez-vous enregistrer les modifications ?"
            alert.informativeText = "Le fichier \"\(document.displayName)\" a été modifié."
            alert.addButton(withTitle: "Enregistrer")
            alert.addButton(withTitle: "Ne pas enregistrer")
            alert.addButton(withTitle: "Annuler")
            alert.alertStyle = .warning
            
            let response = alert.runModal()
            switch response {
            case .alertFirstButtonReturn: // Enregistrer
                viewModel.saveActiveDocument()
                viewModel.closeDocument(document)
            case .alertSecondButtonReturn: // Ne pas enregistrer
                viewModel.closeDocument(document)
            default: // Annuler
                break
            }
        } else {
            viewModel.closeDocument(document)
        }
    }
}

/// Bouton d'onglet individuel
struct TabButton: View {
    let document: FileDocument
    let isActive: Bool
    let onSelect: () -> Void
    let onClose: () -> Void
    
    @State private var isHovering = false
    
    var body: some View {
        HStack(spacing: 8) {
            // Icône de fichier (selon le type)
            Image(systemName: iconForLanguage(document.language))
                .font(.system(size: 12))
                .foregroundColor(isActive ? KenCoderTheme.accent : KenCoderTheme.lineNumber)
            
            // Nom du fichier
            Text(document.displayName)
                .font(.system(size: 12, weight: isActive ? .medium : .regular))
                .foregroundColor(isActive ? .white : KenCoderTheme.foreground)
                .lineLimit(1)
            
            // Indicateur dirty ou bouton fermer
            if document.isDirty {
                Circle()
                    .fill(Color.orange)
                    .frame(width: 6, height: 6)
            }
            
            if isHovering || isActive {
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(KenCoderTheme.lineNumber)
                        .frame(width: 16, height: 16)
                        .contentShape(Rectangle())
                }
                .buttonStyle(PlainButtonStyle())
                .onHover { hovering in
                    // Changement de couleur au survol du bouton fermer
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(isActive ? KenCoderTheme.editor : Color.clear)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 6)
                .stroke(isActive ? KenCoderTheme.accent.opacity(0.3) : Color.clear, lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture {
            onSelect()
        }
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.15)) {
                isHovering = hovering
            }
        }
    }
    
    /// Retourne l'icône SF Symbol appropriée selon le langage
    private func iconForLanguage(_ language: ProgrammingLanguage) -> String {
        switch language {
        case .html:
            return "chevron.left.forwardslash.chevron.right"
        case .css:
            return "paintbrush.fill"
        case .javascript:
            return "curlybraces"
        case .php:
            return "gearshape.fill"
        case .json:
            return "doc.text.fill"
        case .xml:
            return "doc.badge.gearshape"
        case .markdown:
            return "text.alignleft"
        case .plainText:
            return "doc.plaintext"
        }
    }
}

#Preview {
    TabBarView(viewModel: {
        let vm = AppViewModel()
        vm.openDocuments = [
            FileDocument(url: URL(fileURLWithPath: "/tmp/test.html"), content: "test", isDirty: false),
            FileDocument(url: URL(fileURLWithPath: "/tmp/style.css"), content: "test", isDirty: true),
            FileDocument(url: URL(fileURLWithPath: "/tmp/script.js"), content: "test", isDirty: false)
        ]
        vm.activeDocument = vm.openDocuments[0]
        return vm
    }())
    .frame(width: 600)
}

