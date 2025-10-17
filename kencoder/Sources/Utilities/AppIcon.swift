//
//  AppIcon.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//  Based on: https://simplykyra.com/appicon/
//

import SwiftUI
#if os(macOS)
import AppKit
#else
import UIKit
#endif

/// Composant SwiftUI pour afficher l'icône de l'application
/// Compatible iOS 17+ et macOS 14+, avec support iOS 26+
public struct AppIconView: View {
    public var placeholderIconName: String = "AppIcon"
    public var placeholderIconBackupName: String = "AppIconBackup"
    
    public init(setIconName: String? = nil, setBackupName: String? = nil) {
        if let thisName = setIconName, !thisName.isEmpty {
            placeholderIconName = thisName
        }
        if let thisName = setBackupName, !thisName.isEmpty {
            placeholderIconBackupName = thisName
        }
    }
    
#if os(macOS)
    var resolvedImage: NSImage? {
        // Essayer l'icône principale
        if let primary = NSImage(named: placeholderIconName) {
            return primary
        }
        // Essayer le nom de l'icône du bundle
        if let fallbackName = Bundle.main.iconFileName,
           let fallback = NSImage(named: fallbackName) {
            return fallback
        }
        // Essayer l'icône de backup
        if let backup = NSImage(named: placeholderIconBackupName) {
            return backup
        }
        // Dernière tentative : chercher dans Assets.xcassets
        if let backup = NSImage(named: "kencoder-logo") {
            return backup
        }
        return nil
    }
#else
    var resolvedImage: UIImage? {
        // Essayer l'icône principale
        if let primary = UIImage(named: placeholderIconName) {
            return primary
        }
        // Essayer le nom de l'icône du bundle
        if let fallbackName = Bundle.main.iconFileName,
           let fallback = UIImage(named: fallbackName) {
            return fallback
        }
        // Essayer l'icône de backup
        if let backup = UIImage(named: placeholderIconBackupName) {
            return backup
        }
        return nil
    }
#endif
    
    public var body: some View {
        Group {
#if os(macOS)
            if let iconImage = resolvedImage {
                Image(nsImage: iconImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(10.0)
            } else {
                // Fallback : icône système
                Image(systemName: "chevron.left.forwardslash.chevron.right")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(Color(hex: "59C2FF"))
                    .padding(8)
            }
#else
            if let iconImage = resolvedImage {
                Image(uiImage: iconImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(10.0)
            } else {
                // Fallback : icône système
                Image(systemName: "chevron.left.forwardslash.chevron.right")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(Color(hex: "59C2FF"))
                    .padding(8)
            }
#endif
        }
    }
}

/// Extension pour récupérer le nom de l'icône depuis Info.plist
extension Bundle {
    var iconFileName: String? {
        #if os(macOS)
        // macOS utilise CFBundleIconFile
        if let iconName = infoDictionary?["CFBundleIconFile"] as? String {
            return iconName
        }
        // Ou CFBundleIcons pour les nouvelles versions
        if let icons = infoDictionary?["CFBundleIcons"] as? [String: Any],
           let primaryIcon = icons["CFBundlePrimaryIcon"] as? [String: Any],
           let iconFiles = primaryIcon["CFBundleIconFiles"] as? [String],
           let iconName = iconFiles.first {
            return iconName
        }
        #else
        // iOS utilise CFBundleIcons
        if let icons = infoDictionary?["CFBundleIcons"] as? [String: Any],
           let primaryIcon = icons["CFBundlePrimaryIcon"] as? [String: Any],
           let iconFiles = primaryIcon["CFBundleIconFiles"] as? [String],
           let iconName = iconFiles.last {
            return iconName
        }
        #endif
        return nil
    }
}

