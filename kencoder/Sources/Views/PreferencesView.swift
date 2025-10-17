//
//  PreferencesView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Vue des préférences de l'application
struct PreferencesView: View {
    @AppStorage("editor.fontSize") private var fontSize: Int = 14
    @AppStorage("editor.tabSize") private var tabSize: Int = 4
    @AppStorage("editor.useSpaces") private var useSpaces: Bool = true
    @AppStorage("editor.autoSave") private var autoSave: Bool = false
    @AppStorage("editor.theme") private var themeName: String = "dark-theme"
    @AppStorage("editor.showLineNumbers") private var showLineNumbers: Bool = true
    @AppStorage("editor.wrapText") private var wrapText: Bool = false
    
    @State private var selectedTab: PreferenceTab = .editor
    
    enum PreferenceTab: String, CaseIterable {
        case editor = "Éditeur"
        case appearance = "Apparence"
        case advanced = "Avancé"
    }
    
    var body: some View {
        HStack(spacing: 0) {
            // Sidebar des catégories
            VStack(alignment: .leading, spacing: 4) {
                ForEach(PreferenceTab.allCases, id: \.self) { tab in
                    Button(action: { selectedTab = tab }) {
                        HStack {
                            Image(systemName: iconForTab(tab))
                                .font(.system(size: 14))
                                .frame(width: 20)
                            
                            Text(tab.rawValue)
                                .font(.system(size: 13))
                            
                            Spacer()
                        }
                        .foregroundColor(selectedTab == tab ? KenCoderTheme.accent : KenCoderTheme.foreground)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(selectedTab == tab ? KenCoderTheme.editor : Color.clear)
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                
                Spacer()
            }
            .padding(8)
            .frame(width: 150)
            .background(KenCoderTheme.gutter)
            
            Divider()
                .background(Color(hex: "253340"))
            
            // Contenu des préférences
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    switch selectedTab {
                    case .editor:
                        editorPreferences
                    case .appearance:
                        appearancePreferences
                    case .advanced:
                        advancedPreferences
                    }
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .frame(width: 600, height: 450)
        .background(KenCoderTheme.editor)
    }
    
    // MARK: - Editor Preferences
    
    private var editorPreferences: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Éditeur")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            Divider()
                .background(Color(hex: "253340"))
            
            // Font size
            PreferenceRow(title: "Taille de police") {
                HStack {
                    Slider(value: Binding(
                        get: { Double(fontSize) },
                        set: { fontSize = Int($0) }
                    ), in: 10...24, step: 1)
                    .frame(width: 200)
                    
                    Text("\(fontSize) pt")
                        .font(.system(size: 12))
                        .foregroundColor(KenCoderTheme.lineNumber)
                        .frame(width: 50, alignment: .leading)
                }
            }
            
            // Tab size
            PreferenceRow(title: "Taille de tabulation") {
                HStack {
                    Picker("", selection: $tabSize) {
                        Text("2").tag(2)
                        Text("4").tag(4)
                        Text("8").tag(8)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 150)
                }
            }
            
            // Use spaces
            PreferenceRow(title: "Utiliser des espaces") {
                Toggle("", isOn: $useSpaces)
                    .toggleStyle(.switch)
            }
            
            // Line numbers
            PreferenceRow(title: "Afficher les numéros de ligne") {
                Toggle("", isOn: $showLineNumbers)
                    .toggleStyle(.switch)
            }
            
            // Wrap text
            PreferenceRow(title: "Retour à la ligne automatique") {
                Toggle("", isOn: $wrapText)
                    .toggleStyle(.switch)
            }
            
            // Auto save
            PreferenceRow(title: "Sauvegarde automatique") {
                Toggle("", isOn: $autoSave)
                    .toggleStyle(.switch)
            }
        }
    }
    
    // MARK: - Appearance Preferences
    
    private var appearancePreferences: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Apparence")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            Divider()
                .background(Color(hex: "253340"))
            
            // Theme selector
            PreferenceRow(title: "Thème") {
                Picker("", selection: $themeName) {
                    Text("Sombre").tag("dark-theme")
                    Text("Clair").tag("light-theme")
                }
                .pickerStyle(.segmented)
                .frame(width: 200)
            }
            
            Text("Redémarrage requis pour appliquer le nouveau thème")
                .font(.system(size: 11))
                .foregroundColor(KenCoderTheme.lineNumber)
                .padding(.leading, 16)
        }
    }
    
    // MARK: - Advanced Preferences
    
    private var advancedPreferences: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Avancé")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            Divider()
                .background(Color(hex: "253340"))
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Effacer les données")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(KenCoderTheme.foreground)
                
                Text("Efface toutes les préférences et la session sauvegardée")
                    .font(.system(size: 11))
                    .foregroundColor(KenCoderTheme.lineNumber)
                
                Button("Réinitialiser l'application") {
                    resetPreferences()
                }
                .buttonStyle(.bordered)
                .tint(.red)
                .padding(.top, 4)
            }
        }
    }
    
    // MARK: - Helper Views
    
    private func iconForTab(_ tab: PreferenceTab) -> String {
        switch tab {
        case .editor:
            return "pencil.line"
        case .appearance:
            return "paintpalette"
        case .advanced:
            return "gearshape.2"
        }
    }
    
    // MARK: - Actions
    
    private func resetPreferences() {
        // Réinitialiser les UserDefaults
        let domain = Bundle.main.bundleIdentifier!
        UserDefaults.standard.removePersistentDomain(forName: domain)
        UserDefaults.standard.synchronize()
        
        // Afficher confirmation
        let alert = NSAlert()
        alert.messageText = "Préférences réinitialisées"
        alert.informativeText = "Redémarrez l'application pour appliquer les changements."
        alert.alertStyle = .informational
        alert.addButton(withTitle: "OK")
        alert.runModal()
    }
}

/// Ligne de préférence réutilisable
struct PreferenceRow<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content
    
    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(KenCoderTheme.foreground)
                .frame(width: 200, alignment: .leading)
            
            content()
            
            Spacer()
        }
    }
}

#Preview {
    PreferencesView()
}

