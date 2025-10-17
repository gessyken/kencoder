//
//  FileDocument.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation

/// Représente un document de fichier ouvert dans l'éditeur
struct FileDocument: Identifiable, Equatable {
    let id: UUID
    var url: URL?
    var content: String
    var isDirty: Bool
    var language: ProgrammingLanguage
    
    init(id: UUID = UUID(), url: URL? = nil, content: String = "", isDirty: Bool = false) {
        self.id = id
        self.url = url
        self.content = content
        self.isDirty = isDirty
        self.language = url?.pathExtension.toProgrammingLanguage() ?? .plainText
    }
    
    /// Nom d'affichage du fichier
    var displayName: String {
        if let url = url {
            return url.lastPathComponent
        }
        return "Sans titre"
    }
    
    /// Nom avec indicateur de modification
    var displayNameWithStatus: String {
        let name = displayName
        return isDirty ? "\(name) •" : name
    }
    
    static func == (lhs: FileDocument, rhs: FileDocument) -> Bool {
        lhs.id == rhs.id
    }
}

/// Types de langages supportés
enum ProgrammingLanguage: String, CaseIterable {
    case html = "html"
    case css = "css"
    case javascript = "js"
    case php = "php"
    case plainText = "txt"
    case markdown = "md"
    case json = "json"
    case xml = "xml"
    
    var displayName: String {
        switch self {
        case .html: return "HTML"
        case .css: return "CSS"
        case .javascript: return "JavaScript"
        case .php: return "PHP"
        case .plainText: return "Plain Text"
        case .markdown: return "Markdown"
        case .json: return "JSON"
        case .xml: return "XML"
        }
    }
    
    var fileExtensions: [String] {
        switch self {
        case .html: return ["html", "htm"]
        case .css: return ["css"]
        case .javascript: return ["js", "jsx", "mjs"]
        case .php: return ["php"]
        case .plainText: return ["txt", "text"]
        case .markdown: return ["md", "markdown"]
        case .json: return ["json"]
        case .xml: return ["xml"]
        }
    }
}

extension String {
    /// Convertit une extension de fichier en langage de programmation
    func toProgrammingLanguage() -> ProgrammingLanguage {
        let lowercased = self.lowercased()
        for language in ProgrammingLanguage.allCases {
            if language.fileExtensions.contains(lowercased) {
                return language
            }
        }
        return .plainText
    }
}

