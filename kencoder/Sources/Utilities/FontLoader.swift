//
//  FontLoader.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation
import AppKit

/// Utilitaire pour charger les polices personnalisées
class FontLoader {
    
    /// Charge toutes les polices personnalisées du bundle
    static func loadCustomFonts() {
        let fontNames = [
            "JetBrainsMono-Regular",
            "JetBrainsMono-Bold",
            "JetBrainsMono-Italic"
        ]
        
        for fontName in fontNames {
            loadFont(named: fontName, extension: "ttf")
        }
    }
    
    /// Charge une police spécifique
    /// - Parameters:
    ///   - name: Nom du fichier de police (sans extension)
    ///   - extension: Extension du fichier (ttf, otf)
    private static func loadFont(named name: String, extension ext: String) {
        // Chercher dans Resources/Fonts/
        let resourcePath = "kencoder/Resources/Fonts"
        
        guard let bundle = Bundle.main.path(forResource: name, ofType: ext, inDirectory: resourcePath),
              let fontData = try? Data(contentsOf: URL(fileURLWithPath: bundle)),
              let provider = CGDataProvider(data: fontData as CFData),
              let font = CGFont(provider) else {
            print("⚠️ Impossible de charger la police: \(name).\(ext)")
            return
        }
        
        var error: Unmanaged<CFError>?
        if !CTFontManagerRegisterGraphicsFont(font, &error) {
            if let error = error?.takeRetainedValue() {
                print("⚠️ Erreur lors de l'enregistrement de la police \(name): \(error)")
            }
        } else {
            print("✅ Police chargée: \(name)")
        }
    }
    
    /// Retourne la police JetBrains Mono avec une taille donnée
    /// - Parameter size: Taille de la police
    /// - Returns: NSFont
    static func jetBrainsMono(size: CGFloat = 14, weight: NSFont.Weight = .regular) -> NSFont {
        let fontName: String
        switch weight {
        case .bold:
            fontName = "JetBrainsMono-Bold"
        case .light, .ultraLight, .thin:
            fontName = "JetBrainsMono-Regular" // Pas de version light incluse
        default:
            fontName = "JetBrainsMono-Regular"
        }
        
        if let font = NSFont(name: fontName, size: size) {
            return font
        }
        
        // Fallback vers police monospace système
        return NSFont.monospacedSystemFont(ofSize: size, weight: weight)
    }
}

