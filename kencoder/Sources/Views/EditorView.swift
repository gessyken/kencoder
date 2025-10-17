//
//  EditorView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI
import AppKit

/// Vue principale de l'éditeur de code
/// Affiche un éditeur de texte avec line numbers, status bar, et support complet NSTextView
struct EditorView: View {
    @ObservedObject var viewModel: AppViewModel
    @Binding var document: FileDocument
    
    @State private var cursorPosition: (line: Int, column: Int) = (1, 1)
    @State private var totalLines: Int = 1
    
    var body: some View {
        VStack(spacing: 0) {
            // Barre d'outils supérieure (optionnelle)
            editorToolbar
            
            // Zone d'édition avec line numbers
            HStack(spacing: 0) {
                // Line numbers gutter
                LineNumbersView(
                    text: $document.content,
                    currentLine: cursorPosition.line,
                    totalLines: totalLines
                )
                .frame(width: 50)
                .background(Color(hex: "0A0E14"))
                
                // Éditeur de texte principal
                CodeEditorTextView(
                    text: $document.content,
                    cursorPosition: $cursorPosition,
                    totalLines: $totalLines,
                    onTextChange: {
                        viewModel.markActiveDocumentDirty()
                    },
                    language: document.language
                )
            }
            
            // Status bar inférieure
            StatusBarView(
                fileName: document.displayName,
                language: document.language.displayName,
                line: cursorPosition.line,
                column: cursorPosition.column,
                totalLines: totalLines,
                isDirty: document.isDirty
            )
        }
        .background(Color(hex: "0F1622"))
    }
    
    private var editorToolbar: some View {
        HStack {
            Text(document.displayNameWithStatus)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white)
            
            Spacer()
            
            // Boutons de la toolbar (à implémenter plus tard)
            Button(action: {
                viewModel.saveActiveDocument()
            }) {
                Image(systemName: "square.and.arrow.down")
                    .foregroundColor(Color(hex: "59C2FF"))
            }
            .buttonStyle(PlainButtonStyle())
            .help("Enregistrer (⌘S)")
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(Color(hex: "0A0E14"))
    }
}

/// Vue affichant les numéros de ligne
struct LineNumbersView: View {
    @Binding var text: String
    let currentLine: Int
    let totalLines: Int
    
    var body: some View {
        ScrollView {
            VStack(alignment: .trailing, spacing: 0) {
                ForEach(1...max(totalLines, 1), id: \.self) { lineNumber in
                    Text("\(lineNumber)")
                        .font(.custom("JetBrainsMono-Regular", size: 13))
                        .foregroundColor(
                            lineNumber == currentLine ?
                            Color(hex: "ACB6BF") : Color(hex: "4D5566")
                        )
                        .frame(height: 17) // Hauteur d'une ligne
                        .padding(.trailing, 8)
                }
            }
            .padding(.top, 4)
        }
        .scrollDisabled(true) // Sera synchronisé avec l'éditeur
    }
}

/// Status bar en bas de l'éditeur
struct StatusBarView: View {
    let fileName: String
    let language: String
    let line: Int
    let column: Int
    let totalLines: Int
    let isDirty: Bool
    
    var body: some View {
        HStack(spacing: 16) {
            // Nom du fichier et état
            HStack(spacing: 4) {
                if isDirty {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 6, height: 6)
                }
                Text(fileName)
                    .font(.system(size: 11))
                    .foregroundColor(Color(hex: "B3B1AD"))
            }
            
            Divider()
                .frame(height: 12)
            
            // Langage
            Text(language)
                .font(.system(size: 11))
                .foregroundColor(Color(hex: "B3B1AD"))
            
            Spacer()
            
            // Position du curseur
            HStack(spacing: 12) {
                Text("Ligne \(line), Col \(column)")
                    .font(.system(size: 11))
                    .foregroundColor(Color(hex: "B3B1AD"))
                
                Text("\(totalLines) lignes")
                    .font(.system(size: 11))
                    .foregroundColor(Color(hex: "626A73"))
            }
            
            // Encodage
            Text("UTF-8")
                .font(.system(size: 11))
                .foregroundColor(Color(hex: "626A73"))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
        .background(Color(hex: "0A0E14"))
    }
}

/// Wrapper SwiftUI pour NSTextView (éditeur de texte natif)
struct CodeEditorTextView: NSViewRepresentable {
    @Binding var text: String
    @Binding var cursorPosition: (line: Int, column: Int)
    @Binding var totalLines: Int
    var onTextChange: () -> Void
    let language: ProgrammingLanguage
    
    func makeNSView(context: Context) -> NSScrollView {
        let scrollView = NSTextView.scrollableTextView()
        
        guard let textView = scrollView.documentView as? NSTextView else {
            return scrollView
        }
        
        // Configuration du text view
        configureTextView(textView)
        
        // Définir le delegate
        textView.delegate = context.coordinator
        
        // Définir le texte initial
        textView.string = text
        
        return scrollView
    }
    
    func updateNSView(_ scrollView: NSScrollView, context: Context) {
        guard let textView = scrollView.documentView as? NSTextView else {
            return
        }
        
        // Mettre à jour le texte si nécessaire
        if textView.string != text {
            let selectedRange = textView.selectedRange()
            textView.string = text
            // Restaurer la sélection si possible
            if selectedRange.location <= text.count {
                textView.setSelectedRange(selectedRange)
            }
        }
        
        // Mettre à jour le nombre total de lignes
        updateLineCount(text: text)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    /// Configure les propriétés du NSTextView
    private func configureTextView(_ textView: NSTextView) {
        // Apparence générale
        textView.backgroundColor = NSColor(Color(hex: "0F1622"))
        textView.textColor = NSColor(Color(hex: "B3B1AD"))
        textView.insertionPointColor = NSColor(Color(hex: "FFCC66"))
        
        // Police monospace
        if let font = NSFont(name: "JetBrainsMono-Regular", size: 14) {
            textView.font = font
        } else {
            textView.font = NSFont.monospacedSystemFont(ofSize: 14, weight: .regular)
        }
        
        // Options d'édition
        textView.isEditable = true
        textView.isSelectable = true
        textView.allowsUndo = true
        
        // Désactiver les substitutions automatiques pour permettre la saisie de "" et ''
        textView.isAutomaticQuoteSubstitutionEnabled = false
        textView.isAutomaticDashSubstitutionEnabled = false
        textView.isAutomaticTextReplacementEnabled = false
        textView.isAutomaticSpellingCorrectionEnabled = false
        textView.smartInsertDeleteEnabled = false
        
        // Permettre la saisie des guillemets droits
        if #available(macOS 10.15, *) {
            textView.usesAdaptiveColorMappingForDarkAppearance = false
        }
        
        // Layout
        textView.isVerticallyResizable = true
        textView.isHorizontallyResizable = false
        textView.autoresizingMask = [.width]
        textView.textContainer?.widthTracksTextView = true
        textView.textContainer?.containerSize = NSSize(width: CGFloat.greatestFiniteMagnitude, height: CGFloat.greatestFiniteMagnitude)
        
        // Marges et padding
        textView.textContainerInset = NSSize(width: 8, height: 4)
        
        // Activer line wrapping
        textView.textContainer?.lineBreakMode = .byCharWrapping
    }
    
    /// Met à jour le nombre de lignes
    private func updateLineCount(text: String) {
        let lines = text.components(separatedBy: .newlines).count
        DispatchQueue.main.async {
            self.totalLines = max(lines, 1)
        }
    }
    
    // MARK: - Coordinator
    
    class Coordinator: NSObject, NSTextViewDelegate {
        var parent: CodeEditorTextView
        private var highlighter: SyntaxHighlighter?
        private var highlightingTimer: Timer?
        
        init(_ parent: CodeEditorTextView) {
            self.parent = parent
            super.init()
            
            // Initialiser le highlighter avec le thème dark
            if let theme = Theme.load(named: "dark-theme") {
                self.highlighter = SyntaxHighlighter(theme: theme)
            }
        }
        
        func textDidChange(_ notification: Notification) {
            guard let textView = notification.object as? NSTextView else {
                return
            }
            
            // Mettre à jour le binding
            DispatchQueue.main.async {
                self.parent.text = textView.string
                self.parent.onTextChange()
                self.parent.updateLineCount(text: textView.string)
                self.updateCursorPosition(textView: textView)
                
                // Appliquer la coloration syntaxique avec debounce
                self.scheduleHighlighting(for: textView)
            }
        }
        
        /// Programme la coloration syntaxique avec un debounce
        private func scheduleHighlighting(for textView: NSTextView) {
            // Annuler le timer précédent
            highlightingTimer?.invalidate()
            
            // Créer un nouveau timer pour appliquer la coloration après 300ms
            highlightingTimer = Timer.scheduledTimer(withTimeInterval: 0.3, repeats: false) { [weak self] _ in
                self?.applyHighlighting(to: textView)
            }
        }
        
        /// Applique la coloration syntaxique
        private func applyHighlighting(to textView: NSTextView) {
            guard let textStorage = textView.textStorage,
                  let highlighter = highlighter else {
                return
            }
            
            // Sauvegarder la position du curseur
            let selectedRange = textView.selectedRange()
            
            // Appliquer la coloration
            highlighter.applyHighlighting(to: textStorage, language: parent.language)
            
            // Restaurer la position du curseur
            textView.setSelectedRange(selectedRange)
        }
        
        func textViewDidChangeSelection(_ notification: Notification) {
            guard let textView = notification.object as? NSTextView else {
                return
            }
            
            updateCursorPosition(textView: textView)
        }
        
        /// Met à jour la position du curseur (ligne et colonne)
        private func updateCursorPosition(textView: NSTextView) {
            let selectedRange = textView.selectedRange()
            let text = textView.string
            
            guard selectedRange.location <= text.count else {
                return
            }
            
            // Calculer la ligne
            let beforeCursor = String(text.prefix(selectedRange.location))
            let line = beforeCursor.components(separatedBy: .newlines).count
            
            // Calculer la colonne (position dans la ligne actuelle)
            let lastNewlineIndex = beforeCursor.lastIndex(of: "\n")
            let column: Int
            if let lastNewlineIndex = lastNewlineIndex {
                let afterNewline = beforeCursor[beforeCursor.index(after: lastNewlineIndex)...]
                column = afterNewline.count + 1
            } else {
                column = beforeCursor.count + 1
            }
            
            DispatchQueue.main.async {
                self.parent.cursorPosition = (line, column)
            }
        }
    }
}

#Preview {
    EditorView(
        viewModel: AppViewModel(),
        document: .constant(FileDocument(
            url: URL(fileURLWithPath: "/tmp/test.html"),
            content: "<!DOCTYPE html>\n<html>\n<head>\n    <title>Test</title>\n</head>\n<body>\n    <h1>Hello KenCoder</h1>\n</body>\n</html>",
            isDirty: false
        ))
    )
}

