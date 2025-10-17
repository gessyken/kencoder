//
//  SyntaxHighlighter.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation
import AppKit

/// Service de coloration syntaxique basé sur regex
class SyntaxHighlighter {
    
    // MARK: - Properties
    
    private let theme: Theme
    private var highlightingRules: [HighlightingRule] = []
    
    // MARK: - Initialization
    
    init(theme: Theme) {
        self.theme = theme
        setupHighlightingRules()
    }
    
    // MARK: - Public Methods
    
    /// Applique la coloration syntaxique à un NSTextStorage
    /// - Parameters:
    ///   - textStorage: NSTextStorage à colorer
    ///   - language: Langage du code
    func applyHighlighting(to textStorage: NSTextStorage, language: ProgrammingLanguage) {
        let text = textStorage.string
        let fullRange = NSRange(location: 0, length: (text as NSString).length)
        
        // Réinitialiser les attributs
        textStorage.removeAttribute(.foregroundColor, range: fullRange)
        textStorage.addAttribute(
            .foregroundColor,
            value: theme.color(from: theme.colors.foreground),
            range: fullRange
        )
        
        // Appliquer les règles selon le langage
        let rules = getRules(for: language)
        
        for rule in rules {
            applyRule(rule, to: textStorage, in: text)
        }
    }
    
    // MARK: - Private Methods
    
    /// Configure toutes les règles de coloration
    private func setupHighlightingRules() {
        // Règles communes (commentaires, strings, numbers)
        highlightingRules.append(contentsOf: [
            // Commentaires ligne simple
            HighlightingRule(
                pattern: "//.*$",
                color: theme.color(from: theme.syntax.comment),
                options: .anchorsMatchLines
            ),
            
            // Commentaires multi-lignes
            HighlightingRule(
                pattern: "/\\*[\\s\\S]*?\\*/",
                color: theme.color(from: theme.syntax.comment)
            ),
            
            // Strings double quotes
            HighlightingRule(
                pattern: "\"(?:[^\"\\\\]|\\\\.)*\"",
                color: theme.color(from: theme.syntax.string)
            ),
            
            // Strings simple quotes
            HighlightingRule(
                pattern: "'(?:[^'\\\\]|\\\\.)*'",
                color: theme.color(from: theme.syntax.string)
            ),
            
            // Numbers
            HighlightingRule(
                pattern: "\\b\\d+(\\.\\d+)?\\b",
                color: theme.color(from: theme.syntax.number)
            )
        ])
    }
    
    /// Retourne les règles spécifiques à un langage
    /// - Parameter language: Langage
    /// - Returns: Array de règles
    private func getRules(for language: ProgrammingLanguage) -> [HighlightingRule] {
        var rules = highlightingRules // Règles communes
        
        switch language {
        case .html:
            rules.append(contentsOf: htmlRules())
        case .css:
            rules.append(contentsOf: cssRules())
        case .javascript:
            rules.append(contentsOf: javascriptRules())
        case .php:
            rules.append(contentsOf: phpRules())
        case .json:
            rules.append(contentsOf: jsonRules())
        default:
            break
        }
        
        return rules
    }
    
    /// Règles HTML
    private func htmlRules() -> [HighlightingRule] {
        return [
            // Tags HTML
            HighlightingRule(
                pattern: "</?[a-zA-Z][a-zA-Z0-9]*",
                color: theme.color(from: theme.syntax.tag)
            ),
            HighlightingRule(
                pattern: "/?>",
                color: theme.color(from: theme.syntax.tag)
            ),
            
            // Attributs
            HighlightingRule(
                pattern: "\\b[a-zA-Z-]+(?==)",
                color: theme.color(from: theme.syntax.attribute)
            ),
            
            // Commentaires HTML
            HighlightingRule(
                pattern: "<!--[\\s\\S]*?-->",
                color: theme.color(from: theme.syntax.comment)
            ),
            
            // DOCTYPE
            HighlightingRule(
                pattern: "<!DOCTYPE[^>]*>",
                color: theme.color(from: theme.syntax.keyword)
            )
        ]
    }
    
    /// Règles CSS
    private func cssRules() -> [HighlightingRule] {
        return [
            // Sélecteurs
            HighlightingRule(
                pattern: "[.#]?[a-zA-Z][a-zA-Z0-9_-]*(?=\\s*\\{)",
                color: theme.color(from: theme.syntax.tag)
            ),
            
            // Propriétés
            HighlightingRule(
                pattern: "[a-zA-Z-]+(?=\\s*:)",
                color: theme.color(from: theme.syntax.property)
            ),
            
            // Valeurs de couleur
            HighlightingRule(
                pattern: "#[0-9a-fA-F]{3,6}\\b",
                color: theme.color(from: theme.syntax.constant)
            ),
            
            // Unités
            HighlightingRule(
                pattern: "\\d+(px|em|rem|%|vh|vw|pt)\\b",
                color: theme.color(from: theme.syntax.number)
            ),
            
            // At-rules
            HighlightingRule(
                pattern: "@[a-zA-Z-]+",
                color: theme.color(from: theme.syntax.keyword)
            )
        ]
    }
    
    /// Règles JavaScript
    private func javascriptRules() -> [HighlightingRule] {
        let keywords = [
            "abstract", "arguments", "await", "boolean", "break", "byte", "case",
            "catch", "char", "class", "const", "continue", "debugger", "default",
            "delete", "do", "double", "else", "enum", "eval", "export", "extends",
            "false", "final", "finally", "float", "for", "function", "goto", "if",
            "implements", "import", "in", "instanceof", "int", "interface", "let",
            "long", "native", "new", "null", "package", "private", "protected",
            "public", "return", "short", "static", "super", "switch", "synchronized",
            "this", "throw", "throws", "transient", "true", "try", "typeof", "var",
            "void", "volatile", "while", "with", "yield", "async", "of"
        ]
        
        return [
            // Keywords
            HighlightingRule(
                pattern: "\\b(" + keywords.joined(separator: "|") + ")\\b",
                color: theme.color(from: theme.syntax.keyword)
            ),
            
            // Functions
            HighlightingRule(
                pattern: "\\b[a-zA-Z_$][a-zA-Z0-9_$]*(?=\\s*\\()",
                color: theme.color(from: theme.syntax.function)
            ),
            
            // Template literals
            HighlightingRule(
                pattern: "`(?:[^`\\\\]|\\\\.)*`",
                color: theme.color(from: theme.syntax.string)
            ),
            
            // Operators
            HighlightingRule(
                pattern: "[+\\-*/%=<>!&|^~?:]",
                color: theme.color(from: theme.syntax.operator)
            )
        ]
    }
    
    /// Règles PHP
    private func phpRules() -> [HighlightingRule] {
        let keywords = [
            "abstract", "and", "array", "as", "break", "callable", "case", "catch",
            "class", "clone", "const", "continue", "declare", "default", "die", "do",
            "echo", "else", "elseif", "empty", "enddeclare", "endfor", "endforeach",
            "endif", "endswitch", "endwhile", "eval", "exit", "extends", "final",
            "finally", "fn", "for", "foreach", "function", "global", "goto", "if",
            "implements", "include", "include_once", "instanceof", "insteadof",
            "interface", "isset", "list", "namespace", "new", "or", "print", "private",
            "protected", "public", "require", "require_once", "return", "static",
            "switch", "throw", "trait", "try", "unset", "use", "var", "while", "xor",
            "yield", "yield from"
        ]
        
        return [
            // PHP tags
            HighlightingRule(
                pattern: "<\\?php|<\\?|\\?>",
                color: theme.color(from: theme.syntax.keyword)
            ),
            
            // Keywords
            HighlightingRule(
                pattern: "\\b(" + keywords.joined(separator: "|") + ")\\b",
                color: theme.color(from: theme.syntax.keyword)
            ),
            
            // Variables
            HighlightingRule(
                pattern: "\\$[a-zA-Z_][a-zA-Z0-9_]*",
                color: theme.color(from: theme.syntax.variable)
            ),
            
            // Functions
            HighlightingRule(
                pattern: "\\b[a-zA-Z_][a-zA-Z0-9_]*(?=\\s*\\()",
                color: theme.color(from: theme.syntax.function)
            )
        ]
    }
    
    /// Règles JSON
    private func jsonRules() -> [HighlightingRule] {
        return [
            // Keys
            HighlightingRule(
                pattern: "\"[^\"]+\"(?=\\s*:)",
                color: theme.color(from: theme.syntax.property)
            ),
            
            // Boolean
            HighlightingRule(
                pattern: "\\b(true|false|null)\\b",
                color: theme.color(from: theme.syntax.keyword)
            )
        ]
    }
    
    /// Applique une règle de coloration
    /// - Parameters:
    ///   - rule: Règle à appliquer
    ///   - textStorage: NSTextStorage
    ///   - text: Texte complet
    private func applyRule(_ rule: HighlightingRule, to textStorage: NSTextStorage, in text: String) {
        guard let regex = rule.regex else { return }
        
        let nsText = text as NSString
        let range = NSRange(location: 0, length: nsText.length)
        
        regex.enumerateMatches(in: text, options: [], range: range) { match, _, _ in
            guard let matchRange = match?.range else { return }
            
            textStorage.addAttribute(
                .foregroundColor,
                value: rule.color,
                range: matchRange
            )
        }
    }
}

// MARK: - Highlighting Rule

/// Règle de coloration syntaxique
struct HighlightingRule {
    let pattern: String
    let color: NSColor
    let regex: NSRegularExpression?
    
    init(pattern: String, color: NSColor, options: NSRegularExpression.Options = []) {
        self.pattern = pattern
        self.color = color
        self.regex = try? NSRegularExpression(pattern: pattern, options: options)
    }
}

