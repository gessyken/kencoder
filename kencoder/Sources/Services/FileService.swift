//
//  FileService.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation
import AppKit
import Combine
import UniformTypeIdentifiers

/// Erreurs possibles lors des opérations de fichiers
enum FileError: LocalizedError {
    case readFailed(String)
    case writeFailed(String)
    case invalidURL
    case fileNotFound
    case permissionDenied
    case unsupportedEncoding
    
    var errorDescription: String? {
        switch self {
        case .readFailed(let reason):
            return "Échec de lecture du fichier : \(reason)"
        case .writeFailed(let reason):
            return "Échec d'écriture du fichier : \(reason)"
        case .invalidURL:
            return "URL de fichier invalide"
        case .fileNotFound:
            return "Fichier introuvable"
        case .permissionDenied:
            return "Permission refusée pour accéder au fichier"
        case .unsupportedEncoding:
            return "Encodage de fichier non supporté"
        }
    }
}

/// Service gérant toutes les opérations de fichiers (ouverture, sauvegarde, etc.)
class FileService: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var currentFile: URL?
    @Published var fileContent: String = ""
    @Published var isDirty: Bool = false
    @Published var lastError: FileError?
    
    // MARK: - Private Properties
    
    private let supportedFileTypes = ["public.plain-text", "public.html", "public.css", 
                                     "com.netscape.javascript-source", "public.php-script",
                                     "public.json", "public.xml"]
    
    // MARK: - Public Methods
    
    /// Ouvre un dialogue de sélection de fichier et charge le fichier sélectionné
    /// - Returns: URL du fichier ouvert, ou nil si annulé
    @discardableResult
    func openFile() -> URL? {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [.plainText, .html, .json, .xml, .javascript, .php, .cssText]
        panel.message = "Choisissez un fichier à ouvrir"
        
        guard panel.runModal() == .OK, let url = panel.url else {
            return nil
        }
        
        do {
            try loadFile(from: url)
            return url
        } catch let error as FileError {
            lastError = error
            showErrorAlert(error)
            return nil
        } catch {
            let fileError = FileError.readFailed(error.localizedDescription)
            lastError = fileError
            showErrorAlert(fileError)
            return nil
        }
    }
    
    /// Ouvre plusieurs fichiers
    /// - Returns: Array des URLs des fichiers ouverts
    func openFiles() -> [URL] {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        panel.allowedContentTypes = [.plainText, .html, .json, .xml, .javascript, .php, .cssText]
        panel.message = "Choisissez un ou plusieurs fichiers à ouvrir"
        
        guard panel.runModal() == .OK else {
            return []
        }
        
        return panel.urls
    }
    
    /// Ouvre un dossier (projet)
    /// - Returns: URL du dossier sélectionné, ou nil si annulé
    func openFolder() -> URL? {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.message = "Choisissez un dossier de projet"
        
        guard panel.runModal() == .OK, let url = panel.url else {
            return nil
        }
        
        // Démarrer l'accès security-scoped pour le dossier
        // Cela donne accès au dossier ET à tous ses fichiers
        if url.startAccessingSecurityScopedResource() {
            print("✅ Accès au dossier autorisé: \(url.path)")
        } else {
            print("⚠️ Impossible d'accéder au dossier: \(url.path)")
        }
        
        return url
    }
    
    /// Charge le contenu d'un fichier depuis une URL
    /// - Parameter url: URL du fichier à charger
    func loadFile(from url: URL) throws {
        // Vérifier que le fichier existe
        guard FileManager.default.fileExists(atPath: url.path) else {
            throw FileError.fileNotFound
        }
        
        // Commencer l'accès sécurisé (sandboxing)
        guard url.startAccessingSecurityScopedResource() else {
            throw FileError.permissionDenied
        }
        
        defer {
            url.stopAccessingSecurityScopedResource()
        }
        
        do {
            // Lire le contenu du fichier
            let content = try String(contentsOf: url, encoding: .utf8)
            
            // Mettre à jour les propriétés
            DispatchQueue.main.async { [weak self] in
                self?.currentFile = url
                self?.fileContent = content
                self?.isDirty = false
                self?.lastError = nil
            }
        } catch {
            // Tenter avec d'autres encodages si UTF-8 échoue
            if let content = try? String(contentsOf: url, encoding: .isoLatin1) {
                DispatchQueue.main.async { [weak self] in
                    self?.currentFile = url
                    self?.fileContent = content
                    self?.isDirty = false
                    self?.lastError = nil
                }
            } else {
                throw FileError.unsupportedEncoding
            }
        }
    }
    
    /// Sauvegarde le fichier actuel (overwrite)
    /// - Parameter content: Contenu à sauvegarder (optionnel, utilise fileContent par défaut)
    /// - Returns: true si succès, false sinon
    @discardableResult
    func saveFile(content: String? = nil) -> Bool {
        guard let url = currentFile else {
            // Si pas de fichier actuel, utiliser "Enregistrer sous..."
            return saveFileAs(content: content) != nil
        }
        
        let contentToSave = content ?? fileContent
        
        do {
            try writeFile(to: url, content: contentToSave)
            
            DispatchQueue.main.async { [weak self] in
                self?.fileContent = contentToSave
                self?.isDirty = false
                self?.lastError = nil
            }
            
            return true
        } catch let error as FileError {
            lastError = error
            showErrorAlert(error)
            return false
        } catch {
            let fileError = FileError.writeFailed(error.localizedDescription)
            lastError = fileError
            showErrorAlert(fileError)
            return false
        }
    }
    
    /// Affiche un dialogue "Enregistrer sous" et sauvegarde le fichier
    /// - Parameter content: Contenu à sauvegarder (optionnel, utilise fileContent par défaut)
    /// - Returns: URL du fichier sauvegardé, ou nil si annulé
    @discardableResult
    func saveFileAs(content: String? = nil) -> URL? {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.plainText, .html, .json, .xml, .javascript, .php, .cssText]
        panel.canCreateDirectories = true
        panel.message = "Enregistrer le fichier"
        panel.nameFieldStringValue = currentFile?.lastPathComponent ?? "Sans titre.txt"
        
        guard panel.runModal() == .OK, let url = panel.url else {
            return nil
        }
        
        let contentToSave = content ?? fileContent
        
        do {
            try writeFile(to: url, content: contentToSave)
            
            DispatchQueue.main.async { [weak self] in
                self?.currentFile = url
                self?.fileContent = contentToSave
                self?.isDirty = false
                self?.lastError = nil
            }
            
            return url
        } catch let error as FileError {
            lastError = error
            showErrorAlert(error)
            return nil
        } catch {
            let fileError = FileError.writeFailed(error.localizedDescription)
            lastError = fileError
            showErrorAlert(fileError)
            return nil
        }
    }
    
    /// Écrit le contenu dans un fichier
    /// - Parameters:
    ///   - url: URL de destination
    ///   - content: Contenu à écrire
    func writeFile(to url: URL, content: String) throws {
        // Commencer l'accès sécurisé (sandboxing)
        guard url.startAccessingSecurityScopedResource() else {
            throw FileError.permissionDenied
        }
        
        defer {
            url.stopAccessingSecurityScopedResource()
        }
        
        do {
            try content.write(to: url, atomically: true, encoding: .utf8)
        } catch {
            throw FileError.writeFailed(error.localizedDescription)
        }
    }
    
    /// Lit le contenu d'un fichier (helper method)
    /// - Parameter url: URL du fichier
    /// - Returns: Contenu du fichier
    func readFile(from url: URL) throws -> String {
        guard url.startAccessingSecurityScopedResource() else {
            throw FileError.permissionDenied
        }
        
        defer {
            url.stopAccessingSecurityScopedResource()
        }
        
        do {
            return try String(contentsOf: url, encoding: .utf8)
        } catch {
            // Fallback vers ISO Latin 1
            if let content = try? String(contentsOf: url, encoding: .isoLatin1) {
                return content
            }
            throw FileError.unsupportedEncoding
        }
    }
    
    /// Crée un nouveau fichier vide
    func createNewFile() {
        DispatchQueue.main.async { [weak self] in
            self?.currentFile = nil
            self?.fileContent = ""
            self?.isDirty = false
            self?.lastError = nil
        }
    }
    
    /// Marque le fichier comme modifié
    func markDirty() {
        if !isDirty {
            DispatchQueue.main.async { [weak self] in
                self?.isDirty = true
            }
        }
    }
    
    /// Affiche une alerte d'erreur
    /// - Parameter error: Erreur à afficher
    private func showErrorAlert(_ error: FileError) {
        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "Erreur"
            alert.informativeText = error.localizedDescription
            alert.alertStyle = .critical
            alert.addButton(withTitle: "OK")
            alert.runModal()
        }
    }
}

// MARK: - UTType Extensions

extension UTType {
    /// Type PHP (compatible macOS 13+)
    static let php: UTType = {
        UTType(filenameExtension: "php") ?? .plainText
    }()
    
    /// Type JavaScript (compatible macOS 13+)
    static let javascript: UTType = {
        UTType(filenameExtension: "js") ?? .sourceCode
    }()
    
    /// Type CSS (compatible macOS 13+)
    /// Note: UTType.css n'existe que depuis macOS 15.0
    static let cssText: UTType = {
        if #available(macOS 15.0, *) {
            return .css
        } else {
            return UTType(filenameExtension: "css") ?? UTType(mimeType: "text/css") ?? .plainText
        }
    }()
}

