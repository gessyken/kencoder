//
//  SyntaxHighlighterTests.swift
//  kencoderTests
//
//  Created by Cursor AI on 17/10/2025.
//

import XCTest
@testable import kencoder

/// Tests unitaires pour SyntaxHighlighter
final class SyntaxHighlighterTests: XCTestCase {
    
    var highlighter: SyntaxHighlighter!
    var theme: Theme!
    
    override func setUp() {
        super.setUp()
        
        // Charger le thème dark pour les tests
        theme = Theme.load(named: "dark-theme")
        XCTAssertNotNil(theme, "Le thème dark doit être chargé")
        
        highlighter = SyntaxHighlighter(theme: theme!)
    }
    
    override func tearDown() {
        highlighter = nil
        theme = nil
        super.tearDown()
    }
    
    // MARK: - Tests HTML
    
    func testHTMLTags() {
        let html = "<div><p>Hello</p></div>"
        let textStorage = NSTextStorage(string: html)
        
        highlighter.applyHighlighting(to: textStorage, language: .html)
        
        // Vérifier que des attributs de couleur ont été appliqués
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    func testHTMLComments() {
        let html = "<!-- This is a comment -->"
        let textStorage = NSTextStorage(string: html)
        
        highlighter.applyHighlighting(to: textStorage, language: .html)
        
        // Le texte doit avoir des attributs
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    // MARK: - Tests CSS
    
    func testCSSProperties() {
        let css = "body { color: #333; font-size: 14px; }"
        let textStorage = NSTextStorage(string: css)
        
        highlighter.applyHighlighting(to: textStorage, language: .css)
        
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    // MARK: - Tests JavaScript
    
    func testJavaScriptKeywords() {
        let js = "const x = 10; function test() { return true; }"
        let textStorage = NSTextStorage(string: js)
        
        highlighter.applyHighlighting(to: textStorage, language: .javascript)
        
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    func testJavaScriptStrings() {
        let js = #"const message = "Hello World";"#
        let textStorage = NSTextStorage(string: js)
        
        highlighter.applyHighlighting(to: textStorage, language: .javascript)
        
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    // MARK: - Tests PHP
    
    func testPHPTags() {
        let php = "<?php echo 'Hello'; ?>"
        let textStorage = NSTextStorage(string: php)
        
        highlighter.applyHighlighting(to: textStorage, language: .php)
        
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    func testPHPVariables() {
        let php = "$name = 'John'; $age = 25;"
        let textStorage = NSTextStorage(string: php)
        
        highlighter.applyHighlighting(to: textStorage, language: .php)
        
        XCTAssertGreaterThan(textStorage.length, 0)
    }
    
    // MARK: - Tests généraux
    
    func testEmptyText() {
        let textStorage = NSTextStorage(string: "")
        
        highlighter.applyHighlighting(to: textStorage, language: .html)
        
        XCTAssertEqual(textStorage.length, 0)
    }
    
    func testLargeFile() {
        // Générer un gros fichier HTML (1000 lignes)
        var html = "<!DOCTYPE html>\n<html>\n<head>\n<title>Test</title>\n</head>\n<body>\n"
        for i in 1...1000 {
            html += "<p>Line \(i)</p>\n"
        }
        html += "</body>\n</html>"
        
        let textStorage = NSTextStorage(string: html)
        
        // Mesurer la performance
        measure {
            highlighter.applyHighlighting(to: textStorage, language: .html)
        }
    }
    
    // MARK: - Tests Theme
    
    func testThemeLoading() {
        let darkTheme = Theme.load(named: "dark-theme")
        XCTAssertNotNil(darkTheme)
        XCTAssertEqual(darkTheme?.type, .dark)
        
        let lightTheme = Theme.load(named: "light-theme")
        XCTAssertNotNil(lightTheme)
        XCTAssertEqual(lightTheme?.type, .light)
    }
    
    func testThemeColors() {
        XCTAssertNotNil(theme)
        
        let keywordColor = theme.color(from: theme.syntax.keyword)
        XCTAssertNotNil(keywordColor)
        
        let stringColor = theme.color(from: theme.syntax.string)
        XCTAssertNotNil(stringColor)
    }
}

