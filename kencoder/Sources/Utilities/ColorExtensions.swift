//
//  ColorExtensions.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Extension pour créer des couleurs depuis hex
extension Color {
    /// Initialise une couleur depuis une chaîne hexadécimale
    /// - Parameter hex: Chaîne hex (avec ou sans #)
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

/// Extension NSColor pour compatibilité AppKit
extension NSColor {
    /// Initialise une NSColor depuis une chaîne hexadécimale
    /// - Parameter hex: Chaîne hex (avec ou sans #)
    convenience init(hex: String) {
        let color = Color(hex: hex)
        let nsColor = NSColor(color)
        self.init(
            red: nsColor.redComponent,
            green: nsColor.greenComponent,
            blue: nsColor.blueComponent,
            alpha: nsColor.alphaComponent
        )
    }
}

/// Thème de couleurs de KenCoder
struct KenCoderTheme {
    // Couleurs de fond
    static let background = Color(hex: "0B0E14")
    static let editor = Color(hex: "0F1622")
    static let gutter = Color(hex: "0A0E14")
    static let selection = Color(hex: "253340")
    
    // Couleurs de texte
    static let foreground = Color(hex: "B3B1AD")
    static let lineNumber = Color(hex: "4D5566")
    static let lineNumberActive = Color(hex: "ACB6BF")
    
    // Couleurs UI
    static let cursor = Color(hex: "FFCC66")
    static let accent = Color(hex: "59C2FF")
    static let statusBar = Color(hex: "0A0E14")
    
    // Couleurs de syntaxe
    static let keyword = Color(hex: "FF8F40")
    static let function = Color(hex: "FFB454")
    static let string = Color(hex: "AAD94C")
    static let number = Color(hex: "D2A6FF")
    static let comment = Color(hex: "626A73")
    static let type = Color(hex: "59C2FF")
    static let constant = Color(hex: "FFEE99")
    static let operator_ = Color(hex: "F29668")
    static let property = Color(hex: "F07178")
    static let tag = Color(hex: "39BAE6")
    static let attribute = Color(hex: "FFB454")
}

