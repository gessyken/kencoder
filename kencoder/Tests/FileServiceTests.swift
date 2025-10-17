//
//  FileServiceTests.swift
//  kencoderTests
//
//  Created by Cursor AI on 17/10/2025.
//

import XCTest
@testable import kencoder

/// Tests unitaires pour FileService
final class FileServiceTests: XCTestCase {
    
    var fileService: FileService!
    var tempDirectory: URL!
    
    override func setUp() {
        super.setUp()
        fileService = FileService()
        
        // Créer un répertoire temporaire pour les tests
        tempDirectory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        
        try? FileManager.default.createDirectory(
            at: tempDirectory,
            withIntermediateDirectories: true
        )
    }
    
    override func tearDown() {
        // Nettoyer le répertoire temporaire
        try? FileManager.default.removeItem(at: tempDirectory)
        fileService = nil
        tempDirectory = nil
        super.tearDown()
    }
    
    // MARK: - Tests de lecture
    
    func testReadFile_Success() throws {
        // Given: Un fichier temporaire avec du contenu
        let testContent = "Hello, KenCoder!\nLine 2\nLine 3"
        let testFileURL = tempDirectory.appendingPathComponent("test.txt")
        try testContent.write(to: testFileURL, atomically: true, encoding: .utf8)
        
        // When: On lit le fichier
        let content = try fileService.readFile(from: testFileURL)
        
        // Then: Le contenu doit correspondre
        XCTAssertEqual(content, testContent, "Le contenu lu doit correspondre au contenu écrit")
    }
    
    func testReadFile_WithUTF8Encoding() throws {
        // Given: Un fichier avec des caractères UTF-8 (accents français)
        let testContent = "Bonjour! Voici des accents: é à ù ç œ"
        let testFileURL = tempDirectory.appendingPathComponent("utf8.txt")
        try testContent.write(to: testFileURL, atomically: true, encoding: .utf8)
        
        // When: On lit le fichier
        let content = try fileService.readFile(from: testFileURL)
        
        // Then: Les accents doivent être préservés
        XCTAssertEqual(content, testContent, "Les caractères UTF-8 doivent être préservés")
    }
    
    func testReadFile_EmptyFile() throws {
        // Given: Un fichier vide
        let testFileURL = tempDirectory.appendingPathComponent("empty.txt")
        try "".write(to: testFileURL, atomically: true, encoding: .utf8)
        
        // When: On lit le fichier
        let content = try fileService.readFile(from: testFileURL)
        
        // Then: Le contenu doit être vide
        XCTAssertEqual(content, "", "Un fichier vide doit retourner une chaîne vide")
    }
    
    func testReadFile_NonExistentFile() {
        // Given: Une URL vers un fichier inexistant
        let nonExistentURL = tempDirectory.appendingPathComponent("nonexistent.txt")
        
        // When/Then: La lecture doit échouer
        XCTAssertThrowsError(try fileService.readFile(from: nonExistentURL)) { error in
            // Vérifier que c'est bien une erreur de type FileError
            XCTAssertTrue(error is FileError || error is CocoaError)
        }
    }
    
    // MARK: - Tests d'écriture
    
    func testWriteFile_Success() throws {
        // Given: Du contenu à écrire
        let testContent = "Test content for writing"
        let testFileURL = tempDirectory.appendingPathComponent("write-test.txt")
        
        // When: On écrit le fichier
        try fileService.writeFile(to: testFileURL, content: testContent)
        
        // Then: Le fichier doit exister et contenir le bon contenu
        XCTAssertTrue(FileManager.default.fileExists(atPath: testFileURL.path))
        let readContent = try String(contentsOf: testFileURL, encoding: .utf8)
        XCTAssertEqual(readContent, testContent)
    }
    
    func testWriteFile_Overwrite() throws {
        // Given: Un fichier existant
        let testFileURL = tempDirectory.appendingPathComponent("overwrite.txt")
        try "Original content".write(to: testFileURL, atomically: true, encoding: .utf8)
        
        // When: On écrit par-dessus
        let newContent = "New content"
        try fileService.writeFile(to: testFileURL, content: newContent)
        
        // Then: Le contenu doit être mis à jour
        let readContent = try String(contentsOf: testFileURL, encoding: .utf8)
        XCTAssertEqual(readContent, newContent)
    }
    
    func testWriteFile_LargeContent() throws {
        // Given: Un gros contenu (10000 lignes)
        let largeContent = (1...10000).map { "Line \($0)" }.joined(separator: "\n")
        let testFileURL = tempDirectory.appendingPathComponent("large.txt")
        
        // When: On écrit le fichier
        try fileService.writeFile(to: testFileURL, content: largeContent)
        
        // Then: Le fichier doit être écrit correctement
        XCTAssertTrue(FileManager.default.fileExists(atPath: testFileURL.path))
        let readContent = try String(contentsOf: testFileURL, encoding: .utf8)
        XCTAssertEqual(readContent, largeContent)
    }
    
    // MARK: - Tests de chargement dans FileService
    
    func testLoadFile_UpdatesProperties() throws {
        // Given: Un fichier temporaire
        let testContent = "Test content"
        let testFileURL = tempDirectory.appendingPathComponent("load-test.txt")
        try testContent.write(to: testFileURL, atomically: true, encoding: .utf8)
        
        // When: On charge le fichier via loadFile
        try fileService.loadFile(from: testFileURL)
        
        // Then: Les propriétés du service doivent être mises à jour
        // Attendre que les mises à jour async se propagent
        let expectation = self.expectation(description: "Properties updated")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertEqual(self.fileService.currentFile, testFileURL)
            XCTAssertEqual(self.fileService.fileContent, testContent)
            XCTAssertFalse(self.fileService.isDirty)
            expectation.fulfill()
        }
        
        waitForExpectations(timeout: 1.0)
    }
    
    func testSaveFile_WithCurrentFile() throws {
        // Given: Un fichier chargé
        let testFileURL = tempDirectory.appendingPathComponent("save-test.txt")
        try "Initial content".write(to: testFileURL, atomically: true, encoding: .utf8)
        try fileService.loadFile(from: testFileURL)
        
        // When: On modifie et sauvegarde
        let newContent = "Modified content"
        fileService.fileContent = newContent
        fileService.markDirty()
        
        let expectation = self.expectation(description: "File saved")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            let success = self.fileService.saveFile(content: newContent)
            XCTAssertTrue(success)
            
            // Then: Le fichier doit être mis à jour
            let savedContent = try? String(contentsOf: testFileURL, encoding: .utf8)
            XCTAssertEqual(savedContent, newContent)
            XCTAssertFalse(self.fileService.isDirty)
            expectation.fulfill()
        }
        
        waitForExpectations(timeout: 1.0)
    }
    
    // MARK: - Tests de création de nouveau fichier
    
    func testCreateNewFile_ResetsState() {
        // Given: Un état avec fichier chargé
        fileService.currentFile = URL(fileURLWithPath: "/tmp/test.txt")
        fileService.fileContent = "Some content"
        fileService.isDirty = true
        
        // When: On crée un nouveau fichier
        fileService.createNewFile()
        
        // Then: L'état doit être réinitialisé
        let expectation = self.expectation(description: "State reset")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertNil(self.fileService.currentFile)
            XCTAssertEqual(self.fileService.fileContent, "")
            XCTAssertFalse(self.fileService.isDirty)
            expectation.fulfill()
        }
        
        waitForExpectations(timeout: 1.0)
    }
    
    // MARK: - Tests de marquage dirty
    
    func testMarkDirty_SetsFlag() {
        // Given: Un fichier propre
        fileService.isDirty = false
        
        // When: On marque comme dirty
        fileService.markDirty()
        
        // Then: Le flag doit être activé
        let expectation = self.expectation(description: "Dirty flag set")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertTrue(self.fileService.isDirty)
            expectation.fulfill()
        }
        
        waitForExpectations(timeout: 1.0)
    }
    
    // MARK: - Tests des types de fichiers
    
    func testFileDocument_DetectsLanguage() {
        // Test HTML
        let htmlDoc = FileDocument(url: URL(fileURLWithPath: "/tmp/test.html"))
        XCTAssertEqual(htmlDoc.language, .html)
        
        // Test CSS
        let cssDoc = FileDocument(url: URL(fileURLWithPath: "/tmp/style.css"))
        XCTAssertEqual(cssDoc.language, .css)
        
        // Test JavaScript
        let jsDoc = FileDocument(url: URL(fileURLWithPath: "/tmp/script.js"))
        XCTAssertEqual(jsDoc.language, .javascript)
        
        // Test PHP
        let phpDoc = FileDocument(url: URL(fileURLWithPath: "/tmp/index.php"))
        XCTAssertEqual(phpDoc.language, .php)
        
        // Test Plain Text
        let txtDoc = FileDocument(url: URL(fileURLWithPath: "/tmp/readme.txt"))
        XCTAssertEqual(txtDoc.language, .plainText)
    }
    
    func testFileDocument_DisplayName() {
        // Avec URL
        let doc1 = FileDocument(url: URL(fileURLWithPath: "/tmp/test.html"))
        XCTAssertEqual(doc1.displayName, "test.html")
        
        // Sans URL
        let doc2 = FileDocument()
        XCTAssertEqual(doc2.displayName, "Sans titre")
    }
    
    func testFileDocument_DisplayNameWithStatus() {
        // Propre
        var doc = FileDocument(url: URL(fileURLWithPath: "/tmp/test.html"))
        XCTAssertEqual(doc.displayNameWithStatus, "test.html")
        
        // Modifié
        doc.isDirty = true
        XCTAssertEqual(doc.displayNameWithStatus, "test.html •")
    }
    
    // MARK: - Tests de performance
    
    func testReadPerformance_MediumFile() throws {
        // Given: Un fichier de taille moyenne (1000 lignes)
        let content = (1...1000).map { "Line \($0) with some content" }.joined(separator: "\n")
        let testFileURL = tempDirectory.appendingPathComponent("medium.txt")
        try content.write(to: testFileURL, atomically: true, encoding: .utf8)
        
        // When/Then: La lecture doit être rapide
        measure {
            _ = try? fileService.readFile(from: testFileURL)
        }
    }
    
    func testWritePerformance_MediumFile() throws {
        // Given: Du contenu de taille moyenne
        let content = (1...1000).map { "Line \($0) with some content" }.joined(separator: "\n")
        let testFileURL = tempDirectory.appendingPathComponent("perf-write.txt")
        
        // When/Then: L'écriture doit être rapide
        measure {
            try? fileService.writeFile(to: testFileURL, content: content)
        }
    }
}

