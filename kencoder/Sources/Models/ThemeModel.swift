//
//  ThemeModel.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation
import AppKit

/// Modèle représentant un thème de coloration
struct Theme: Codable {
    let name: String
    let type: ThemeType
    let colors: ThemeColors
    let syntax: SyntaxColors
    
    enum ThemeType: String, Codable {
        case dark
        case light
    }
}

/// Couleurs générales du thème
struct ThemeColors: Codable {
    let background: String
    let editor: String
    let gutter: String
    let selection: String
    let cursor: String
    let foreground: String
    let lineNumber: String
    let lineNumberActive: String
    let statusBar: String
    let tabBackground: String
    let tabActiveBackground: String
    let sidebar: String
}

/// Couleurs de syntaxe
struct SyntaxColors: Codable {
    let keyword: String
    let function: String
    let variable: String
    let string: String
    let number: String
    let comment: String
    let type: String
    let constant: String
    let `operator`: String
    let property: String
    let tag: String
    let attribute: String
    let value: String
    let punctuation: String
}

extension Theme {
    /// Charge un thème depuis un fichier JSON
    /// - Parameter name: Nom du fichier (sans .json)
    /// - Returns: Theme chargé, ou nil si erreur
    static func load(named name: String) -> Theme? {
        let resourcePath = "kencoder/Resources/Themes"
        
        guard let bundle = Bundle.main.path(forResource: name, ofType: "json", inDirectory: resourcePath),
              let data = try? Data(contentsOf: URL(fileURLWithPath: bundle)),
              let theme = try? JSONDecoder().decode(Theme.self, from: data) else {
            print("⚠️ Impossible de charger le thème: \(name)")
            return nil
        }
        
        print("✅ Thème chargé: \(theme.name)")
        return theme
    }
    
    /// Convertit une couleur hex du thème en NSColor
    /// - Parameter hex: Chaîne hex
    /// - Returns: NSColor
    func color(from hex: String) -> NSColor {
        return NSColor(hex: hex)
    }
}

